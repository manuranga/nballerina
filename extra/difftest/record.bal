import ballerina/file;
import ballerina/io;

// What shrinking shows of a case, or of what a transform makes of it: the program and its outcomes.
type Exhibit record {|
    "original"|"transformed" name;
    string program;
    string[] outcomes;
|};

// Runs the case of a generator without holes and, if transform is not "", what the transform makes of it.
function exhibits(string dir, string[] generator, string transform) returns Exhibit[]|error {
    check freshDir(dir);
    Case[] cases = check templateCases(dir, template("", [], generator), [[]], transform == "" ? [] : [transform]);
    map<map<Outcome>> outcomes = check runCases(dir, cases);
    Exhibit[] shown = [];
    // JBUG the compiler crashes if this is a query with the query for texts in its select
    foreach Case c in cases {
        string[] texts = from var [impl, o] in outcomes.entries()
                         let Outcome? x = o[c.id]
                         where x != ()
                         select outcomeText(impl, x) + (x.stdout == "" ? "" : "\n" + x.stdout);
        shown.push({ name: c.acceptance == () ? "original" : "transformed", program: re `.*${LABEL}.*\n`.replace(pack([c])[0], ""), outcomes: texts });
    }
    return shown;
}

function exhibitLines(Exhibit e) returns string[] => [string `${e.name}.bal:`, "```ballerina", e.program + "```", ...e.outcomes];

// Records a group that has been shrunk as a finding: a directory, named by a hash of the signature and the
// shrunk generator, with the generator, its programs, a write-up, and a draft of an issue to be edited.
// Nothing is recorded if what the group was shrunk to is a known bug.
function recordGroup(string guided, Session s, Group g, Known[] known) returns RecordEntry|error {
    ShrinkEntry[] shrinks = from Logged e in s.entries where e is ShrinkEntry && e.group == g.id select e;
    if g.signature.startsWith(REJECTED) || shrinks.length() == 0 {
        return error(string `${g.id} must be a finding, and shrunk first`);
    }
    ShrinkEntry shrink = shrinks[shrinks.length() - 1];
    string generator = "\n".'join(...shrink.lines) + "\n";
    string ref = check knownRef(known, g.signature, [generator]);
    if ref != "" && !ref.endsWith("?") {
        return { group: g.id, known: ref };
    }
    string id = "F-" + hash(g.signature + generator);
    string dir = string `${guided}/findings/${id}`;
    if !check file:test(dir, file:EXISTS) {
        check file:createDir(dir, file:RECURSIVE);
        check io:fileWriteString(dir + "/generator.balg", generator);
        string[] verdict = re ` \| `.split(g.signature);
        string[] body = [];
        foreach Exhibit e in shrink.exhibits {
            check io:fileWriteString(string `${dir}/${e.name}.bal`, e.program);
            body.push("", ...exhibitLines(e));
        }
        string[] runs = from Logged e in s.entries where e is RunEntry && e.groups.some(x => x.id == g.id) select e.replay;
        string[] writeUp = [
            string `# ${id}: ${verdict[0]}`, "",
            ...verdict.slice(1), "",
            string `Session ${s.name}, group ${g.id}: ${g.cases.length()} cases; shrunk to ${shrink.shrunk}, then by lines.`,
            string `Replay: ${runs[0]}`,
            ...body
        ];
        check io:fileWriteString(dir + "/README.md", "\n".'join(...writeUp) + "\n");
        check io:fileWriteString(dir + "/issue.md", "\n".'join(...[verdict[0], ...body]) + "\n");
        check io:fileWriteString(string `${guided}/findings/index.md`, string `- ${id}: ${verdict[0]} (session ${s.name}, ${g.id})${"\n"}`, io:APPEND);
    }
    return { group: g.id, id, dir };
}
