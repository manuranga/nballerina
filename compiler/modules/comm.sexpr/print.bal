type Indenter function(int[]) returns boolean;

public function prettyPrint(Data[] topLevel, Indenter indentAt) returns string {
    string[] buf = [];
    boolean afterFirst = false;
    foreach var l in topLevel {
        if !afterFirst {
            buf.push("\n");
            afterFirst = false;
        }
        append(buf, indentAt, l, 0, []);
    }
    return "".'join(...buf);
}

function append(string[] buf, Indenter indentAt, Data sexpr, int level, int[] index, boolean space = false) {
    if sexpr is Data[] {
        if indentAt(index) {
            buf.push("\n");
            foreach var _ in 0 ..< level {
                buf.push("    ");
            }
        }
        else if space {
            buf.push(" ");
        }
        buf.push("(");
        boolean afterFirst = false;
        int indexLast = index.length();
        index.push(0);
        foreach var item in sexpr {
            append(buf, indentAt, item, level + 1, index, afterFirst);
            index[indexLast] += 1;
            afterFirst = true;
        }
        _ = index.pop();
        buf.push(")");
        return;
    }
    if space {
        buf.push(" ");
    }
    if sexpr is String {
        buf.push("\"", sexpr.s, "\"");
    }
    else {
        buf.push(sexpr.toString());
    }
}
