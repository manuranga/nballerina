import wso2/nballerina.comm.err;
import wso2/nballerina.nback;
import wso2/nballerina.comm.diagnostic as d;
import ballerina/io;
import ballerina/file;

type TestKind "output" | "panic" | "error" | "parser-error";

type BaltTestHeader record {|
    TestKind 'Test\-Case;
    string...;
|};

type BaltTestCase record {|
    int offset;
    BaltTestHeader header;
    string[] content;
|};

enum State {
    BOF,
    HEADER,
    CONTENT
}

// " " is a good approximation
// http://www.bitdance.com/blog/2011/04/11_01_Email6_Rewriting_Header_Folding/
const CONTINUATION_WS = " ";

function compileBaltFile(string filename, string basename, string outDir, nback:Options nbackOptions, Options options) returns error? {
    BaltTestCase[] tests = check parseBalt(filename);
    int failures = 0;
    foreach var [i, t] in tests.enumerate() {
        string outBasename = check chooseBaltCaseOutputFilename(filename, t, i);
        LlvmEmitter emitter = new(check file:joinPath(outDir, outBasename), nbackOptions, options);
        CompileError? err = compileBalFile({ lines: t.content }, basename, emitter);
        string? failure = baltFailure(t, err);
        if failure != () {
            string id = t.header["Case-Id"] ?: string `${filename}:${t.offset}`;
            io:println(string `${id}: ${failure}`);
            failures += 1;
        }
        else if t.header.Test\-Case is "output"|"panic" {
            string? expectOutDir = options.expectOutDir;
            string expectFilename = check file:joinPath(expectOutDir ?: outDir, outBasename) + ".txt";
            check io:fileWriteLines(expectFilename, expect(t.content));
        }
    }
    if failures > 0 {
        return error(string `${failures} cases in ${filename} failed to compile as expected`);
    }
}

// An error case expects a semantic error on a line with `@error`; a parser-error case expects
// a syntax error on the first such line.
function baltFailure(BaltTestCase t, CompileError? err) returns string? {
    TestKind kind = t.header.Test\-Case;
    if kind is "output"|"panic" {
        return err == () ? () : "unexpected " + errorString(err);
    }
    if err !is err:Semantic|err:Syntax {
        return err == () ? "expected an error" : "unexpected " + errorString(err);
    }
    int line = d:locationLineColumn(err.detail().location)[0];
    int[] errorLines = from var [i, l] in t.content.enumerate() where l.includes("// " + ERROR_MARKER) select i + 1;
    boolean ok;
    if kind == "error" {
        ok = err is err:Semantic && errorLines.indexOf(line) != ();
    }
    else {
        ok = err is err:Syntax && errorLines.length() > 0 && errorLines[0] == line;
    }
    return ok ? () : "unexpected " + errorString(err);
}

function errorString(CompileError err) returns string {
    if err is err:Diagnostic {
        d:Diagnostic diag = err.detail();
        return string `${diag.category} error at line ${d:locationLineColumn(diag.location)[0]}: ${diag.message}`;
    }
    return err.message();
}

function parseBalt(string path) returns  BaltTestCase[]|io:Error|file:Error|err:Diagnostic {
    BaltTestCase[] tests = [];
    string[] lines = check io:fileReadLines(path);

    BaltTestHeader? maybeHeader = ();
    string? prevFiledBody  = ();
    string? prevFiledName  = ();
    string[] content = [];
    int offset = 0;

    State s = BOF;
    foreach var [i, l] in lines.enumerate() {
        if l.startsWith("Test-Case:") {
            if s != BOF {
                BaltTestHeader header = <BaltTestHeader>maybeHeader;
                tests.push({ offset, header, content });
            }
            s = HEADER;

            offset = i + 1;
            content = [];
            var [fName, fBody] = parseField(l);
            maybeHeader = {Test\-Case: <TestKind>fBody};
            prevFiledBody = fBody;
            prevFiledName = fName;
        }
        else if s == HEADER {
            if l == "" {
                s = CONTENT;
            }
            else {
                BaltTestHeader header = <BaltTestHeader>maybeHeader;
                // possible improvement: support other white spaces
                if l.startsWith(" ") {
                    if prevFiledName == () ||  prevFiledBody == () {
                        panic err:impossible("folded field body without field");
                    }
                    header[<string>prevFiledName] = <string>prevFiledBody + l;
                } else {
                    var [fName, fBody] = parseField(l);
                    header[fName] = fBody;
                    prevFiledName = fName;
                    prevFiledBody = fBody;
                }
            }
        }
        else if s == CONTENT {
            content.push(l);
        }
        else {
            BOF _ = s;
            // xxx add file path
            return error("file should start with 'Test-Case:' header field");
        }
    }
    if s == HEADER {
        return error("header without content at EOF ");
    }
    else if s == BOF {
        return error("empty file");
    }
    else {
        BaltTestHeader header = <BaltTestHeader>maybeHeader;
        tests.push({offset, header, content});
    }
    return tests;
}

function parseField(string s) returns [string, string] {
    int? i = s.indexOf(":");
    if i == () {
        panic error("Missing `:` in field : " + s);
    } else {
        string fieldName = s.substring(0, i);
        string fieldValue = s.substring(i + 1);
        return [fieldName, fieldValue.trim()];
    }
}

const OUTPUT_MARKER = "@output";
const ERROR_MARKER = "@error";
const PANIC_MARKER = "@panic";

function expect(string[] src) returns string[] {
    string[] expect = [];
    foreach var [i, l] in src.enumerate() {
        int? comment = l.indexOf("//");
        if comment == () {
            continue;
        }

        int begin = <int> comment + 2;
        int? output = l.indexOf(OUTPUT_MARKER, begin);
        if output != () {
            expect.push(l.substring(output + OUTPUT_MARKER.length() + 1));
        }
        int? err = l.indexOf(ERROR_MARKER, begin);
        if err != () {
            expect.push(ERROR_MARKER);
        }
        int? pnk = l.indexOf(PANIC_MARKER, begin);
        if pnk != () {
            string msg = l.substring(pnk + PANIC_MARKER.length() + 1);
            expect.push("panic: line " + (i + 1).toString() + ": " + msg);
        }
    }
    return expect;
}

// A case with a Case-Id header is named by the ID, which is its last word.
function chooseBaltCaseOutputFilename(string filename, BaltTestCase t, int i) returns string|file:Error {
    string basename = check file:basename(filename);
    basename = basename.substring(0, basename.length() - 5);
    string kind = testKindToLetter(t.header.Test\-Case);
    string? caseId = t.header["Case-Id"];
    if caseId != () {
        return basename + "-" + caseId.substring((caseId.lastIndexOf(" ") ?: -1) + 1) + "-" + kind;
    }
    return basename + pad4(i.toString()) + "L" + pad4(t.offset.toString()) + "-" + kind;
}

function testKindToLetter(TestKind k) returns string:Char {
    match k {
        "error"|"parser-error" => {
            return "e";
        }
        "panic" => {
            return "p";
        }
        "output" => {
            return "v";
        }
        _ => {
            panic err:impossible();
        }
    }
}

function pad4(string s) returns string {
    int len = s.length() ;
    if len < 4 {
        return "0000".substring(len) + s;
    }
    return s;
}
