import wso2/nballerina.bir.sexpr as bsexpr;
import wso2/nballerina.types.sexpr as tsexpr;
import wso2/nballerina.bir;
import wso2/nballerina.comm.err;
import wso2/nballerina.comm.sexpr as csexpr;
import wso2/nballerina.types as t;

public function toBirText(bir:Module birMod) returns string|err:Semantic|err:Unimplemented {
    bir:FunctionDefn[] functionDefns = birMod.getFunctionDefns();
    t:Context tc = birMod.getTypeContext();
    bsexpr:Module mod = [];
    map<tsexpr:Atom> bindings = {};
    foreach int i in 0 ..< functionDefns.length() {
        bir:FunctionDefn defn = functionDefns[i];
        bir:FunctionCode code = check birMod.generateFunctionCode(i);
        bir:File file = birMod.getPartFile(defn.partIndex);
        mod.push(bsexpr:func(tc, bindings, defn, code, file));
    }
    bsexpr:Atoms atoms = ["atoms"];
    foreach var [k, v] in bindings.entries() {
        atoms.push([k, v]);
    }
    mod.unshift(atoms);
    return csexpr:prettyPrint(mod, indentAt);
}

function indentAt(int[] index) returns boolean {
    match index {
        [5]|[5, _]|[6]|[6, _] => {
            return true;
        }
        [6, _, var n] => {
            return n > 1;
        }
        _ => {
            return false;
        }
    }
}
