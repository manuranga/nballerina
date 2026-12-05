// A test case is a module, either a whole .bal file or a case in a .balt file.
type TestCase readonly & record {|
    // The value of the Test-Case field of a .balt case, otherwise ""
    string kind = "";
    // Line in the file where src starts
    int line = 1;
    string src;
|};

const PARSER_ERROR = "parser-error";

type Classification readonly & record {|
    boolean inSubset;
    string reason = "";
|};

// Splits a .balt file, in the format of the spec's conformance tests, into its cases.
function baltCases(string balt) returns TestCase[] {
    TestCase[] cases = [];
    string[] lines = re `\n`.split(balt);
    int i = 0;
    while i < lines.length() {
        if !lines[i].startsWith("Test-Case:") {
            i += 1;
            continue;
        }
        string kind = lines[i].substring("Test-Case:".length()).trim();
        while i < lines.length() && lines[i].trim() != "" {
            i += 1;
        }
        int begin = i + 1;
        i = begin;
        while i < lines.length() && !lines[i].startsWith("Test-Case:") {
            i += 1;
        }
        cases.push({ kind, line: begin + 1, src: "\n".'join(...lines.slice(int:min(begin, i), i)) });
    }
    return cases;
}

// A case is in the subset if root matches it. A parser-error case cannot match, so instead it is in
// the subset if matching fails on the line of its first expected error: then no construct outside
// the subset comes before the error.
function classify(Bnf b, string root, TestCase t) returns Classification {
    Token[] tokens = sourceTokens(t.src);
    int? index = failureIndex(b, root, tokens);
    if index == () {
        return t.kind == PARSER_ERROR ? { inSubset: false, reason: "no syntax error" } : { inSubset: true };
    }
    int failure = reportedIndex(tokens, index);
    int line = t.line - 1 + (failure < tokens.length() ? tokens[failure].line : re `\n`.split(t.src).length());
    string at = failure < tokens.length() ? string `${tokens[failure].text} at line ${line}` : "end of input";
    if t.kind != PARSER_ERROR {
        return { inSubset: false, reason: string `unexpected ${at}` };
    }
    int? errorLine = firstErrorLine(t);
    if errorLine == line {
        return { inSubset: true };
    }
    return { inSubset: false, reason: string `unexpected ${at}, but first error expected at line ${errorLine ?: 0}` };
}

// A method call that the subset does not allow fails at its parenthesis, but its name says more.
function reportedIndex(Token[] tokens, int failure) returns int {
    boolean methodName = failure >= 2 && failure < tokens.length() && tokens[failure].text == "("
                         && !tokens[failure - 1].punct && tokens[failure - 2].text == ".";
    return methodName ? failure - 1 : failure;
}

function firstErrorLine(TestCase t) returns int? {
    string[] lines = re `\n`.split(t.src);
    foreach int i in 0 ..< lines.length() {
        if lines[i].includes("// @error") {
            return t.line + i;
        }
    }
    return ();
}
