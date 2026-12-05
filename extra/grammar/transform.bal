import ballerina/file;
import ballerina/io;

// A transform rewrites one node of the parse tree of a program so that the program behaves the same,
// for metamorphic testing: a compiler is wrong if the output of the transformed program differs.
// The transforms are written against the nonterminals of the current subset.
type Transform readonly & record {|
    Acceptance acceptance;
    // Returns the text that replaces the node, or () if the transform does not apply to it
    function (Program p, Node n) returns string? rewrite;
|};

// What a transform preserves of whether a program is accepted, which it may change, since narrowing and
// reachability depend on the form of a condition: with `->` the transformed program is accepted if
// the original is, with `<-` the original is accepted if the transformed program is.
type Acceptance "->"|"<-"|"none";

final readonly & map<Transform> transforms = {
    "split-or": { acceptance: "->", rewrite: splitOr },
    "split-and": { acceptance: "->", rewrite: splitAnd },
    "value-cond": { acceptance: "<-", rewrite: valueCond },
    "cond-value": { acceptance: "none", rewrite: condValue }
};

// Applies the transforms named in names, separated by `+`, in turn, each to the first node in preorder
// that it applies to. Writes the result for each file to which they all apply to a file of the same name in dir.
// Prints what the transforms together preserve of acceptance.
function transformFiles(string paths, string names, string dir, string[] files) returns error? {
    Bnf b = check bnf(layersDefinitions(check readGrammar(paths)));
    Transform[] ts = [];
    foreach string name in re `\+`.split(names) {
        Transform? t = transforms[name];
        if t == () {
            return error(string `no transform ${name}; the transforms are ${" ".'join(...transforms.keys())}`);
        }
        ts.push(t);
    }
    io:println(ts.every(t => t.acceptance == ts[0].acceptance) ? ts[0].acceptance : "none");
    foreach string path in files {
        string? src = check io:fileReadString(path);
        foreach Transform t in ts {
            src = src == () ? () : transformed(b, t, src);
        }
        if src != () {
            check io:fileWriteString(check file:joinPath(dir, check file:basename(path)), src);
        }
    }
}

function transformed(Bnf b, Transform t, string src) returns string? {
    Token[] tokens = sourceTokens(src);
    Node? tree = parse(b, MODULE_PART, tokens);
    if tree != () {
        Program p = { path: "", src, tokens, nodes: treeNodes(tree) };
        var rewrite = t.rewrite;
        foreach Node n in p.nodes {
            string? text = rewrite(p, n);
            if text != () {
                var [begin, end] = nodeRange(p, n);
                return src.substring(0, begin) + text + src.substring(end);
            }
        }
    }
    return ();
}

// `if a || b S E`, where E is the else part if any, becomes `if a S else if b S E`.
// In S, a variable narrowed by `a || b` is narrowed at least as much by a or by b alone.
// Does not apply if a is a boolean literal or b is `false`, which would make an S unreachable.
function splitOr(Program p, Node n) returns string? {
    var parts = splitIf(p, n, "logical-or-expr");
    if parts == () || isBooleanLiteral(parts[0]) || parts[1] == "false" {
        return ();
    }
    var [a, b, block, rest] = parts;
    return string `if ${a} ${block} else if ${b} ${block}${rest}`;
}

// `if a && b S E` becomes `if a { if b S E } E`.
// Does not apply if a or b is a boolean literal, which would make S or an E unreachable.
function splitAnd(Program p, Node n) returns string? {
    var parts = splitIf(p, n, "logical-and-expr");
    if parts == () || isBooleanLiteral(parts[0]) || isBooleanLiteral(parts[1]) {
        return ();
    }
    var [a, b, block, rest] = parts;
    return string `if ${a} { if ${b} ${block}${rest} }${rest}`;
}

function isBooleanLiteral(string text) returns boolean => text == "true" || text == "false";

// For an if-else-stmt whose condition is an application of the binary operator of production:
// the text of the operands, of the block, and of what follows the block.
function splitIf(Program p, Node n, string production) returns [string, string, string, string]? {
    [Node, Node]? ops = n.name == "if-else-stmt" ? operands(n.children[0], production) : ();
    if ops == () {
        return ();
    }
    Node block = n.children[1];
    return [nodeText(p, ops[0]), nodeText(p, ops[1]), nodeText(p, block), p.src.substring(nodeRange(p, block)[1], nodeRange(p, n)[1])];
}

function operands(Node n, string production) returns [Node, Node]? {
    if n.name == production {
        return n.children.length() == 2 ? [n.children[0], n.children[1]] : ();
    }
    return n.children.length() == 1 ? operands(n.children[0], production) : ();
}

// `boolean v = e;` becomes `boolean v = false; if e { v = true; }`, so that e is compiled as a condition.
// The original is rejected only if e is, and then so is the transformed program.
// Does not apply if e is a single token, as it is after the transform.
function valueCond(Program p, Node n) returns string? {
    if n.name != "local-var-decl-stmt" {
        return ();
    }
    Node e = n.children[3];
    string[] texts = from Node c in n.children select nodeText(p, c);
    if texts.slice(0, 2) != ["", "boolean"] || texts[2] == "_" || e.end - e.begin == 1 {
        return ();
    }
    return string `boolean ${texts[2]} = false; if ${texts[3]} { ${texts[2]} = true; }`;
}

// A statement `if e S E` becomes `boolean v = e; if v S E` with a new variable v, so that e is compiled as a value.
// This loses the narrowing by e, so S and E may be rejected, and makes them reachable whatever the type of e,
// so they may be accepted. Does not apply if e is a single token, as it is after the transform.
function condValue(Program p, Node n) returns string? {
    Node? stmt = n.name == "statement" ? n.children[0] : ();
    if stmt == () || stmt.name != "if-else-stmt" {
        return ();
    }
    Node e = stmt.children[0];
    if e.end - e.begin == 1 {
        return ();
    }
    string v = string `cond${n.begin}`;
    return string `boolean ${v} = ${nodeText(p, e)}; if ${v}${p.src.substring(nodeRange(p, e)[1], nodeRange(p, n)[1])}`;
}
