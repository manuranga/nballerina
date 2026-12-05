import ballerina/lang.regexp;

// Cases with the same signature are taken to have the same cause. A signature is a verdict followed by
// the kind and message of each outcome that the verdict is about. With no other implementation to compare with,
// the verdict on a case is the first of these that holds:
// - `crash` or `timeout`, the kind of its outcome;
// - `sanitizer` if its outcome with sanitizers is not the same;
// - `check failed` if a line of its output starts with FAIL, by which a case says that it found itself wrong;
// - for a transformed case, `T changes output` if its output is not that of its original, or `T breaks acceptance`
//   if only one of them is accepted, that is not what transform T preserves, and the error is not UNREACHABLE;
// - `rejected` if it is not transformed and has a compile error, which is expected of some cases of a generator;
// - `ok`.
function caseSignature(Case c, map<map<Outcome>> outcomes) returns string {
    map<Outcome> nballerina = outcomes.get("nballerina");
    Outcome o = nballerina.get(c.id);
    Outcome? asan = outcomes.get("nballerina-asan")[c.id];
    string transform = c.id.substring((c.id.indexOf("/") ?: c.id.length() - 1) + 1);
    string[] sig = [OK, outcomeText("nballerina", o)];
    if o.kind is "crash"|"timeout" {
        sig[0] = o.kind;
    }
    else if asan != () && !same(o, asan) {
        sig = [SANITIZER, sig[1], outcomeText("nballerina-asan", asan)];
    }
    else if o.stdout.startsWith(FAIL) || o.stdout.includes("\n" + FAIL) {
        sig[0] = CHECK_FAILED;
    }
    else if c.acceptance == () {
        sig[0] = o.kind is ErrorKind ? REJECTED : OK;
    }
    else {
        Outcome original = nballerina.get(c.id.substring(0, c.id.length() - transform.length() - 1));
        boolean was = original.kind is "output"|"panic";
        boolean now = o.kind is "output"|"panic";
        string verdict = was && now ? (same(original, o) ? OK : "changes output")
                         : ((was && o.kind is ErrorKind && !o.reason.includes(UNREACHABLE) && c.acceptance == "->") || (now && original.kind is ErrorKind && c.acceptance == "<-") ? "breaks acceptance" : OK);
        if verdict != OK {
            sig = [string `${transform} ${verdict}`, outcomeText("original", original), outcomeText("transformed", o)];
        }
    }
    return SEPARATOR.'join(...sig);
}

const OK = "ok";
const REJECTED = "rejected";
const SANITIZER = "sanitizer";
const CHECK_FAILED = "check failed";
// A transform that moves a condition whose type is a singleton can make code unreachable, which is an error
// that does not count against the transform preserving acceptance.
const UNREACHABLE = "unreachable code";
const FAIL = "@fail";
const SEPARATOR = " | ";

// The kind of the outcome, and its reason without what varies between programs with the same cause:
// locations, addresses and numbers.
function outcomeText(string name, Outcome o) returns string {
    string message = re `0x[0-9a-f]+|[0-9]+`.replaceAll(re `[^ ]*\.bal:[0-9:]+ `.replaceAll(o.reason, ""), "N");
    return string `${name}: ${message.startsWith(o.kind) ? "" : o.kind + " "}${message}`.trim();
}

type Group record {|
    // `G` and a number; a signature has the same id throughout a session
    string id;
    string signature;
    string[] cases;
    // Reference of the known bug that all the cases match; ends with `?` if only the signature matches
    string known = "";
    // Whether the session had not seen the signature before
    boolean fresh;
|};

// Groups the cases that are not OK by signature. Ids continue those of the earlier groups of the session, by signature.
function groupCases(map<Group> earlier, Case[] cases, map<map<Outcome>> outcomes, Known[] known) returns Group[]|error {
    map<Group> groups = {};
    map<string[]> originals = {};
    int n = earlier.length();
    foreach Case c in cases {
        string sig = caseSignature(c, outcomes);
        if sig.startsWith(OK) {
            continue;
        }
        if !groups.hasKey(sig) {
            Group? g = earlier[sig];
            n += g == () ? 1 : 0;
            groups[sig] = { id: g?.id ?: string `G${n}`, signature: sig, cases: [], fresh: g == () };
            originals[sig] = [];
        }
        groups.get(sig).cases.push(c.id);
        originals.get(sig).push(...from Case x in cases where x.id == re `/.*`.replace(c.id, "") select x.text);
    }
    foreach Group g in groups {
        g.known = check knownRef(known, g.signature, originals.get(g.signature));
    }
    return groups.toArray();
}

// Whether the group is a finding that is not known, as opposed to cases that are rejected or a known bug.
function isFinding(Group g) returns boolean {
    return !g.signature.startsWith(REJECTED) && (g.known == "" || g.known.endsWith("?"));
}

type Known readonly & record {|
    // A fork issue (`#58`) or a published issue of another project (`ballerina-lang#28869`)
    string ref;
    // Regular expression found in the signature
    string signature;
    // Regular expressions each found in the source of the case, before any transform; a signature that
    // matches without them is only a hint
    string[] constructs;
    // Generator in the directory of the list, and the transforms, with which the bug shows
    string repro;
    string transforms = "";
|};

// Returns the reference of the first known bug whose signature matches and whose constructs are in every source;
// failing that, of the first whose signature matches, followed by `?`; failing that, "".
function knownRef(Known[] known, string sig, string[] sources) returns string|error {
    string hint = "";
    foreach Known k in known {
        if (check regexp:fromString(k.signature)).find(sig) != () {
            regexp:RegExp[] constructs = from string c in k.constructs select check regexp:fromString(c);
            if constructs.length() > 0 && sources.every(s => constructs.every(c => c.find(s) != ())) {
                return k.ref;
            }
            hint = hint == "" ? k.ref + "?" : hint;
        }
    }
    return hint;
}
