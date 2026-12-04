// Comparison of the outcomes of a program on the three implementations.

type Outcomes readonly & record {|
    Outcome nballerina;
    Outcome jballerina;
    Outcome nutcracker;
|};

// Only "agree" is not a finding.
type Category "agree"|"nballerina crash"|"nballerina differs"|"unimplemented in subset"
    |"jballerina differs"|"nutcracker differs"|"all differ"|"error kind differs";

final readonly & Category[] categories = [
    "agree", "nballerina crash", "nballerina differs", "unimplemented in subset",
    "jballerina differs", "nutcracker differs", "all differ", "error kind differs"
];

function category(Outcomes o) returns Category {
    var { nballerina: nb, jballerina: jb, nutcracker: nc } = o;
    if nb.kind == "crash" {
        return "nballerina crash";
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
        return nb.kind == "unimplemented" ? "unimplemented in subset" : "nballerina differs";
    }
    return nbjb ? "nutcracker differs" : nbnc ? "jballerina differs" : "all differ";
}

function same(Outcome x, Outcome y) returns boolean => x.kind == y.kind && x.stdout == y.stdout;
