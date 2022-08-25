import nballerina.bir;
import nballerina.comm.err;
import nballerina.comm.diagnostic as d;
import nballerina.types.sexpr as tsexpr;
import nballerina.comm.sexpr;
import nballerina.types as t;

public readonly class VirtualFile {
    *d:File;

    public function directory() returns string? {
        return;
    }

    public function filename() returns string {
        return "";
    }

    public function lineColumn(d:Position pos) returns d:LineColumn {
        return [0, 0];
    }

    public function lineContent(d:Position|d:Range range) returns [string, string, string] {
        return ["", "", ""];
    }

    public function qNameRange(d:Position startPos) returns d:Range {
        return {startPos: 0, endPos: 0};
    }
}

type FunctionCode record {|
    [BlocksTag, Block...] blocks;
    [RegistersTag, Register...] registers;
|};

class Module {
    *bir:Module;
    final bir:ModuleId id;
    final VirtualFile[] files;
    final t:Context tc;
    final readonly & bir:FunctionDefn[] functionDefns;
    final FunctionCode[] code;

    function init(bir:ModuleId id, readonly & bir:FunctionDefn[] functionDefns, FunctionCode[] code, VirtualFile[] files, t:Context tc) {
        self.id = id;
        self.files = files;
        self.tc = tc;
        self.functionDefns = functionDefns;
        self.code = code;
    }

    public function getId() returns bir:ModuleId => self.id;

    public function getTypeContext() returns t:Context => self.tc;

    public function generateFunctionCode(int i) returns bir:FunctionCode|err:Semantic|err:Unimplemented {
        return functionCodeFromSexpr(self.tc, {}, self.code[i]);
    }
   
    public function finish() returns err:Semantic? {
    }

    public function getFunctionDefns() returns readonly & bir:FunctionDefn[] {
        return self.functionDefns;

    }

    public function getPartFile(int partIndex) returns VirtualFile {
        VirtualFile f = new();
        return f;
    }

    public function getPartFiles() returns VirtualFile[] {
        return from var f in self.files select f;
    }

    public function symbolToString(int partIndex, bir:Symbol sym) returns string {
        return "xxx";
    }
}

function functionCodeFromSexpr(t:Context tc, map<tsexpr:Atom> bindings, FunctionCode code) returns bir:FunctionCode {
    var { blocks, registers } = code;
    bir:FunctionCode result = {};
    map<bir:Register> regs = {};
    foreach int i in 1 ..< registers.length() {
        bir:Register reg;
        // JBUG: extra cast to any
        var x = <Register><any>registers[i];
        bir:RegisterKind kind = x[1];
        int number = i - 1;
        t:SemType semType = tsexpr:semTypeFromSexpr(tc.env, bindings, x[2]);
        d:Position? pos = ();
        string? name = ();
        sexpr:Symbol regName = x[0];
        if !regName.startsWith("r.") {
            panic error("register name must start with 'r.' but was " + regName); // pr-todo: should we even enfoce this? I think not
        }
        if x[1] == bir:PARAM_REGISTER_KIND {
            bir:ParamRegister paramReg = { kind: bir:PARAM_REGISTER_KIND, name: regName.substring(2), pos: 0, number, semType, scope: {
                scope: (),
                startPos: 0,
                endPos: 0
                } };
            reg = paramReg;
        }
        // pr-todo: add other reg types
        else {
            bir:RegisterBase genraicReg = {kind, name, pos, number, semType};
            reg = checkpanic genraicReg.cloneWithType();
        }
        regs[regName] = reg;
        result.registers.push(reg);
    }
    map<bir:Label> blockLabels = {};
    foreach int i in 1 ..< blocks.length() {
        var blockSexpr = <Block><any>blocks[i];
        bir:Insn[] insns = [];
        blockLabels[blockSexpr[0]] = i - 1;
        foreach int j in 2 ..< blockSexpr.length() {
            insns.push(insnFromSexpr(tc, regs, blockLabels, <Insn><any>blockSexpr[j]));
        }
        result.blocks.push({ label: i - 1, insns });
    }
    return result;
}


function insnFromSexpr(t:Context tc, map<bir:Register> regs, map<bir:Label> blockLabels, Insn insn) returns bir:Insn {
    match insn {
        ["call", var moduleGet, var result, ...var argsSexpr] => {
            bir:Symbol symbol = symbolFromSexpr(<ModuleGet>moduleGet);
            bir:FunctionSignature signature = { returnType: t:INT, paramTypes: [], restParamType: () };
            bir:FunctionRef func = { symbol, signature, erasedSignature: signature };
            bir:Operand[] args = from var arg in argsSexpr select operandFromSexpr(tc, regs, arg);
            bir:CallInsn call = { func, args: args.cloneReadOnly(), pos: 0, result: {
                number: checkpanic int:fromString((<string>result).substring(2)),
                semType:  t:INT,
                pos: (),
                name: ()
            } };
            return call;
        }
        ["equal", var result, var op1, var op2] => {
            bir:EqualityInsn ret = { result: <bir:TmpRegister>regs[<string>result] , op: "==", operands: [operandFromSexpr(tc, regs, op1), operandFromSexpr(tc, regs, op2)], pos: 0 };
            return ret; 
        }
        ["ret", var op] => {
            bir:RetInsn ret = { operand: operandFromSexpr(tc, regs, op), pos: 0 };
            return ret; 
        }
        ["branch", var dest] => {
            bir:BranchInsn br = { dest: blockLabel(blockLabels, <string>dest), pos: 0 }; // assumeing block refs are fwd
            return br; 
        }
    }
    bir:InternalSymbol symbol = { isPublic: false, identifier: "hello" };
    bir:FunctionSignature signature = {
            returnType : t:INT,
            paramTypes  : [],
            restParamType : ()
    };
    bir:FunctionRef func = { symbol, signature, erasedSignature: signature };
    bir:CallInsn call = { func, args: [], pos: 0, result: {
        number: 0,
        semType:  t:INT,
        pos: (),
        name: ()
    } };
    return call;
}

function blockLabel(map<bir:Label> blockLabels, string name) returns bir:Label {
    bir:Label? label = blockLabels[name];
    if label != () {
        return label;
    }
    bir:Label newLabel = blockLabels.length();
    blockLabels[name] = newLabel;
    return newLabel;
}

function symbolFromSexpr(ModuleGet moduleGet) returns bir:Symbol {
    if moduleGet is  ModuleGetInternal {
        bir:InternalSymbol s = { isPublic: false, identifier: moduleGet[1].s };
        return s;
    }
    else if moduleGet is  ModuleGetExternal {
        bir:ExternalSymbol s = { module: { org: moduleGet[1][0].s, names: [""] }, identifier: moduleGet[2].s };
        return s;
    }
    panic error("imposible"); }


function operandFromSexpr(t:Context tc, map<bir:Register> regs, Operand operand) returns bir:Operand {
    if operand is sexpr:Symbol {
        return <bir:Register>regs[operand];
    }
    t:WrappedSingleValue? v = singleValue(operand);
    if v == () {
        panic error("function arguemnt must be reg or const but was " + operand.toString());
    }
    bir:ConstOperand constOprnd = { semType: t:singleton(tc, v.value), value: v.value };
    return constOprnd;
}

function singleValue(sexpr:Data value) returns t:WrappedSingleValue? {
    if value is sexpr:String {
        return { value: value.s } ;
    }
    if value == [] {
        return { value: () };
    }
    if value is t:SingleValue {
        return { value };
    }
    return ();
}

const DEFAULT_ROOT_MODULE_NAME = "root";
final bir:ModuleId DEFAULT_ROOT_MODULE_ID = { org: "", names: [DEFAULT_ROOT_MODULE_NAME] };

public function moduleFromSexpr(Function[] moduleSexpr) returns bir:Module {
    t:Env env = new;
    var tc = t:typeContext(env);
    bir:FunctionDefn[] functionDefns = [];
    FunctionCode[] code = [];
    foreach var func in moduleSexpr {
        t:SemType[] paramTypes = from var t in func[3] select tsexpr:semTypeFromSexpr(env, {}, t);
        functionDefns.push({ symbol: { isPublic: func[2] is PublicVisibility , identifier: func[1].s },
                             signature: { returnType: tsexpr:semTypeFromSexpr(env, {}, func[4]), paramTypes: paramTypes.cloneReadOnly(), restParamType: () },
                             partIndex: 0,
                             position: 0 });
        code.push({ registers: func[5], blocks: func[6] });
    }
    Module mod = new(DEFAULT_ROOT_MODULE_ID, functionDefns.cloneReadOnly(), code, [], tc);
    return mod;
}