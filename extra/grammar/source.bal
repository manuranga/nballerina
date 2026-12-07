import ballerina/lang.regexp;

const GRAMMAR_FENCE = "```grammar";

// Blanks the lines outside ```grammar blocks, so that line numbers stay those of the document.
function markdownGrammar(string md) returns string {
    string[] lines = [];
    boolean inGrammar = false;
    foreach string line in re `\n`.split(md) {
        boolean fence = line.startsWith("```");
        lines.push(inGrammar && !fence ? line : "");
        if fence {
            inGrammar = !inGrammar && line.trim() == GRAMMAR_FENCE;
        }
    }
    return "\n".'join(...lines);
}

// Bugs in the text of the spec's grammar, corrected to what the spec means.
// Each erratum, like each spec change, is applied exactly once, so that one which no longer applies is noticed.
final readonly & [string, string][] specErrata = [
    // Missing `|` between the alternatives of shift-expr
    [
        "expression \"<<\" expression\n   expression \">>\" expression\n   expression \">>>\" expression",
        "expression \"<<\" expression\n   | expression \">>\" expression\n   | expression \">>>\" expression"
    ],
    // Leading `|` in other-type-descriptor
    ["other-type-descriptor :=\n   | type-reference", "other-type-descriptor :=\n   type-reference"],
    // A method, like a field, need not have a visibility qualifier
    ["method-defn :=\n   metadata object-visibility-qual", "method-defn :=\n   metadata [object-visibility-qual]"],
    // Pattern_Syntax is immutable (Unicode UAX #31); these are its characters outside ASCII
    [
        "<em>character with Unicode property Pattern_Syntax=True</em>",
        "0xA1 .. 0xA7 | 0xA9 | 0xAB .. 0xAC | 0xAE | 0xB0 .. 0xB1 | 0xB6 | 0xBB | 0xBF | 0xD7 | 0xF7\n"
            + "   | 0x2010 .. 0x2027 | 0x2030 .. 0x203E | 0x2041 .. 0x2053 | 0x2055 .. 0x205E | 0x2190 .. 0x245F\n"
            + "   | 0x2500 .. 0x2775 | 0x2794 .. 0x2BFF | 0x2E00 .. 0x2E7F | 0x3001 .. 0x3003 | 0x3008 .. 0x3020\n"
            + "   | 0x3030 | 0xFD3E .. 0xFD3F | 0xFE45 .. 0xFE46"
    ]
];

// Changes to the language that nBallerina implements ahead of a released spec,
// listed in the subset doc under "Implemented spec changes".
final readonly & [string, string][] specChanges = [
    // `key` is not reserved
    [
        "key-specifier := \"key\" \"(\" [ field-name (\",\" field-name)* ] \")\"\nkey-type-constraint := \"key\"",
        "key-specifier := \"key\"NR \"(\" [ field-name (\",\" field-name)* ] \")\"\nkey-type-constraint := \"key\"NR"
    ]
];

// Extracts the `<pre class="grammar">` elements of the spec, as spec.awk and grammar.xsl do.
function specGrammar(string html) returns string|error {
    string[] blocks = [];
    int i = 0;
    while true {
        int? begin = html.indexOf("class=\"grammar\">", i);
        if begin == () {
            break;
        }
        i = begin + "class=\"grammar\">".length();
        if !html.substring(int:max(0, begin - 8), begin).trim().endsWith("<pre") {
            continue;
        }
        int? end = html.indexOf("</pre>", i);
        if end == () {
            return error("unterminated grammar element");
        }
        blocks.push(html.substring(i, end).trim());
        i = end;
    }
    string text = "\n\n".'join(...blocks.map(markupText));
    foreach var [before, after] in [...specErrata, ...specChanges] {
        int? k = text.indexOf(before);
        if k == () || text.indexOf(before, k + 1) != () {
            return error(string `does not apply exactly once: ${before}`);
        }
        text = text.substring(0, k) + after + text.substring(k + before.length());
    }
    return text + "\n";
}

// Unknown markup is left as it is, so that parsing the result fails.
function markupText(string html) returns string {
    string s = re `<code>([^<]*)</code>`.replaceAll(html, isolated function(regexp:Groups g) returns string {
        string t = unescape((<regexp:Span>g[1]).substring());
        return t.indexOf("\"") == () ? "\"" + t + "\"" : "'" + t + "'";
    });
    return re `<em>but not</em>`.replaceAll(re `<sub>NR</sub>`.replaceAll(s, "NR"), "but not");
}

isolated function unescape(string s) returns string {
    return re `&amp;`.replaceAll(re `&gt;`.replaceAll(re `&lt;`.replaceAll(s, "<"), ">"), "&");
}
