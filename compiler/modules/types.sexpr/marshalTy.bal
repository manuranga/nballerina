import wso2/nballerina.types as t;


Type?[] uniformTypeNames = [NIL, "boolean", "int", "float", "decimal", "string", "error", "typedesc", "handle", "function", "future", "stream",
                            "list" , "mapping", "table", "xml", "object", "cell"];
public function formSemType(t:Context cx, map<Atom> bindings, t:SemType ty) returns Type {
    if ty == t:NEVER {
        return "never";
    }
    t:SplitSemType { all, some } = t:split(ty);
    if all == t:TOP {
        return ["|", "any", "error"];
    }
    if all == t:ANY {
        return "any";
    }
    ["|", Type...] utUnion = ["|"];
    int bits = all;
    foreach var i in 0 ..< uniformTypeNames.length() {
        if (bits & 1) == 1 {
            Type? ut = uniformTypeNames[i];
            if ut != () {
                utUnion.push(ut);
            }
        }
        bits = bits >> 1;
    }
    foreach var [code, subtype] in some {
        match code {
            t:BT_BOOLEAN => {
                t:BooleanSubtype sub = <t:BooleanSubtype>t:booleanSubtype(subtype);
                utUnion.push(["boolean", sub.value]);
            }
            t:BT_INT => {
                t:IntSubtype ranges = <t:IntSubtype>t:intSubtype(subtype);
                IntSubtype intSubtype = ["int"];
                foreach var range in ranges {
                    if range.min != range.max {
                        intSubtype.push([range.min, range.max]);
                    }
                    else {
                        intSubtype.push(range.min);
                    }
                }
                utUnion.push(intSubtype);
            }
            t:BT_LIST => {
                t:ListAtomicType? lat = t:listAtomicType(cx, ty);
                if lat == () {
                    panic error("unimpl list subtype with data: " + subtype.toString());
                }
                if lat.members.fixedLength == 0 {
                    bindings["someList"] = ["array", formSemType(cx, bindings, lat.rest)];
                }
                else {
                    Type[] members = from var member in lat.members.initial select formSemType(cx, bindings, member);
                    NonRepeatingTuple xxxx = ["list", members];
                    bindings["someList"] = xxxx;
                }
                return "someList";
            }
            _ => {
                panic error("unimpl subtype code: " + code.toString() + " with data: " + subtype.toString());
            }
        }
    }
    return utUnion.length() == 2 ? utUnion[1] : utUnion;
}
