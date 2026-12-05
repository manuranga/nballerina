import ballerina/file;
import ballerina/io;

import wso2/nballerina.types as t;

const SSTT_PAIRS_DIR = "../build/sstt-pairs";

// Writes random pairs of types from the proposition generator, each in a file with a @type test giving
// the relation that nBallerina finds between them, for extra/sstt to check against SSTT.
// Lists, records and functions are kept small, since SSTT spells out each member and is slow on large types.
function writeSsttPairs(int runs, int pairs) returns error? {
    if !check file:test(SSTT_PAIRS_DIR, file:EXISTS) {
        check file:createDir(SSTT_PAIRS_DIR, file:RECURSIVE);
    }
    foreach int i in 0 ..< runs {
        PropositionGenContext cx = new (t:typeContext(new), seed + i, { maxMemberCount: 4, maxParamCount: 6, maxFixedLength: 10 });
        io:println(string `Seed: ${cx.seed}`);
        int[] types = [];
        foreach int depth in 0 ... 5 {
            foreach int _ in 0 ... 60 {
                SubtypeProposition p = generateSubtypeProposition(cx, { depth, rands: [] });
                types.push(p.left, p.right);
            }
        }
        foreach int k in 0 ..< pairs {
            int left = types[cx.random.nextRange(types.length())];
            int right = left;
            // Most pairs of random types are disjoint, which is a weak test; look for one that is not
            foreach int _ in 0 ..< 20 {
                right = types[cx.random.nextRange(types.length())];
                if right != left && intersectionPossible(cx, left, right) {
                    break;
                }
            }
            string? test = pairTest(cx, left, right);
            if test != () {
                string[] lines = [
                    string `// Seed: ${cx.seed}`,
                    "// @type " + test,
                    check cx.types.typeToString(left),
                    check cx.types.typeToString(right)
                ];
                check io:fileWriteLines(string `${SSTT_PAIRS_DIR}/${cx.seed}-${k}.bal`, lines);
            }
        }
    }
}

// The relation that nBallerina finds between two types, or nil if they do not resolve.
function pairTest(PropositionGenContext cx, int left, int right) returns string? {
    t:SemType|TypeBuilderError l = cx.types.semtype(left);
    t:SemType|TypeBuilderError r = cx.types.semtype(right);
    if l is TypeBuilderError || r is TypeBuilderError {
        return ();
    }
    // AstBasedTypeDefBuilder names each definition T followed by its index
    string ln = string `T${left}`;
    string rn = string `T${right}`;
    boolean lr = t:isSubtype(cx.typeContext, l, r);
    boolean rl = t:isSubtype(cx.typeContext, r, l);
    if lr {
        return rl ? ln + " = " + rn : ln + " < " + rn;
    }
    return rl ? rn + " < " + ln : ln + " <> " + rn;
}
