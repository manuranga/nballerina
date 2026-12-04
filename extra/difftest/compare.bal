// Comparison of the outcomes of a program on the three implementations.

type Outcomes readonly & record {|
    Outcome nballerina;
    Outcome jballerina;
    Outcome nutcracker;
|};

// Only "agree" and "rejected" are not findings.
type Category "agree"|"rejected"|"nballerina crash"|"nballerina differs"|"unimplemented in subset"
    |"jballerina differs"|"nutcracker differs"|"all differ"|"error kind differs";

final readonly & Category[] categories = [
    "agree", "rejected", "nballerina crash", "nballerina differs", "unimplemented in subset",
    "jballerina differs", "nutcracker differs", "all differ", "error kind differs"
];

// A program outside the subset may be rejected by nBallerina with a syntax or unimplemented error;
// otherwise it must behave as the spec says, as a program in the subset must. An unimplemented error
// on a program in the subset is a missing restriction of the subset or a bug.
function category(Outcomes o, boolean inSubset) returns Category {
    var { nballerina: nb, jballerina: jb, nutcracker: nc } = o;
    if nb.kind == "crash" {
        return "nballerina crash";
    }
    if nb.kind == "unimplemented" {
        return inSubset ? "unimplemented in subset" : "rejected";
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
