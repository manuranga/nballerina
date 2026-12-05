import ballerina/lang.regexp;

// Comparison of the outcomes of a program on the three implementations.

type Outcomes readonly & record {|
    Outcome nballerina;
    Outcome jballerina;
    Outcome nutcracker;
|};

type NotFinding "agree"|"rejected"|"restricted";

type Category NotFinding|"nballerina crash"|"nballerina differs"|"unimplemented in subset"
    |"jballerina differs"|"nutcracker differs"|"all differ"|"error kind differs";

final readonly & Category[] categories = [
    "agree", "rejected", "restricted", "nballerina crash", "nballerina differs", "unimplemented in subset",
    "jballerina differs", "nutcracker differs", "all differ", "error kind differs"
];

// A program outside the subset may be rejected by nBallerina with a syntax or unimplemented error;
// otherwise it must behave as the spec says, as a program in the subset must. An unimplemented error
// on a program in the subset is right if a semantic restriction of the subset lists its id in restricted;
// otherwise it is a missing restriction or a bug.
function category(Outcomes o, boolean inSubset, readonly & string[] restricted) returns Category {
    var { nballerina: nb, jballerina: jb, nutcracker: nc } = o;
    if nb.kind == "crash" {
        return "nballerina crash";
    }
    if nb.kind == "unimplemented" {
        if !inSubset {
            return "rejected";
        }
        string? id = nb.id;
        return id != () && restricted.indexOf(id) != () ? "restricted" : "unimplemented in subset";
    }
    if !inSubset && nb.kind == "syntax" {
        return "rejected";
    }
    boolean nbjb = same(nb, jb);
    boolean nbnc = same(nb, nc);
    if nbjb && nbnc {
        return "agree";
    }
    if [nb, jb, nc].every(x => x.kind is ErrorKind) {
        return "error kind differs";
    }
    if same(jb, nc) {
        return "nballerina differs";
    }
    return nbjb ? "nutcracker differs" : nbnc ? "jballerina differs" : "all differ";
}

function same(Outcome x, Outcome y) returns boolean => x.kind == y.kind && x.stdout == y.stdout;

// The ids of unimplemented errors that the restrictions of a subset document list, as `(unimplemented: ID, ...)`.
function restrictedIds(string doc) returns readonly & string[] {
    return from var groups in re `\(unimplemented: ([a-z-]+(?:, [a-z-]+)*)\)`.findAllGroups(doc)
           let regexp:Span? ids = groups[1]
           where ids != ()
           from string id in re `, `.split(ids.substring())
           select id;
}
