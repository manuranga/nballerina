import wso2/nballerina.types as t;
import wso2/nballerina.front.syntax as s;
import wso2/nballerina.comm.err;
import wso2/nballerina.comm.diagnostic as d;

type ResolveTypeError err:Semantic|err:Unimplemented;

function createTypeMap(ModuleSymbols mod) returns map<t:SemType> {
    map<t:SemType> defns = {};
    foreach var defn in mod.defns {
        t:SemType t;
        if defn is s:TypeDefn {
            t = <t:SemType>defn.semType;
        }
        else if defn is s:ConstDefn {
            t = (<s:ResolvedConst>defn.resolved)[0];
        }
        else {
            continue;
        }
        defns[defn.name] = t;
    }
    return defns;
}

function resolveTypes(ModuleSymbols mod) returns ResolveTypeError? {
    foreach var defn in mod.defns {
        check resolveDefn(mod, defn);
    }
    check finishDeferredEmptinessChecks(mod);
}

function finishDeferredEmptinessChecks(ModuleSymbols mod) returns ResolveTypeError? {
    if !mod.tc.env.isReady() {
        panic err:impossible("type environment is not ready");
    }
    foreach var { semType, modDefn, td } in mod.deferredEmptinessChecks {
        // XXX When we can give multiple errors we should check all the deferred emptiness checks
        check nonEmptyTypeNoDefer(mod, semType, modDefn, td);
    }
    d:Location? emptyLoc = mod.emptyNonCyclicTypeLocation;
    if emptyLoc !is () {
        return err:semantic("intersection must not be empty", emptyLoc);
    }
}

function nonEmptyTypeNoDefer(ModuleSymbols mod, t:SemType semType, s:ModuleLevelDefn modDefn, s:TypeDesc typeDesc) returns ResolveTypeError? {
    if !t:isEmpty(mod.tc, semType) {
        return;
    }
    d:Position startPos = typeDesc.startPos;
    d:Position endPos = typeDesc.endPos;
    d:Location loc = s:locationInDefn(modDefn, { startPos, endPos });
    if (typeDesc is s:BinaryTypeDesc && typeDesc.op is "&") || t:isMemberNever(mod.tc, semType) {
        return err:semantic("intersection must not be empty", loc);
    }
    if t:isCyclic(mod.tc, semType) {
        return err:semantic("invalid cyclic type", loc);
    }
    mod.emptyNonCyclicTypeLocation = loc;
}

function resolveDefn(ModuleSymbols mod, s:ModuleLevelDefn defn) returns ResolveTypeError? {
    if defn is s:TypeDefn {
        check resolveReachableTypeDefns(mod, defn);
    }
    else if defn is s:ConstDefn {
        _ = check resolveConstDefn(mod, defn);
    }
    else {
        // it's a FunctionDefn
        defn.signature = check resolveFunctionSignature(mod, defn, defn);
    }
}

type TypeDefnVisit record {|
    s:TypeDefn defn;
    s:TypeDefn[] refs;
    int index;
    int low;
|};

// Tarjan's algorithm: resolves each strongly connected component after those it refers to
function resolveReachableTypeDefns(ModuleSymbols mod, s:TypeDefn root) returns ResolveTypeError? {
    map<int> indexes = {};
    TypeDefnVisit[] stack = [];
    pushTypeDefnVisit(mod, stack, indexes, root);
    while stack.length() > 0 {
        TypeDefnVisit v = stack[stack.length() - 1];
        if v.refs.length() > 0 {
            s:TypeDefn ref = v.refs.shift();
            if ref.semType == () {
                int? index = indexes[ref.name];
                if index == () {
                    pushTypeDefnVisit(mod, stack, indexes, ref);
                }
                else {
                    v.low = int:min(v.low, index);
                }
            }
        }
        else {
            _ = stack.pop();
            if v.low == v.index {
                _ = check resolveTypeDefn(mod, v.defn, 0);
            }
            else {
                TypeDefnVisit parent = stack[stack.length() - 1];
                parent.low = int:min(parent.low, v.low);
            }
        }
    }
}

function pushTypeDefnVisit(ModuleSymbols mod, TypeDefnVisit[] stack, map<int> indexes, s:TypeDefn defn) {
    int index = indexes.length();
    indexes[defn.name] = index;
    s:TypeDefn[] refs = [];
    addTypeDefnRefs(mod, refs, defn.td);
    stack.push({ defn, refs, index, low: index });
}

function addTypeDefnRefs(ModuleSymbols mod, s:TypeDefn[] refs, s:TypeDesc? typeDesc) {
    if typeDesc is s:TypeDescRef {
        s:ModuleLevelDefn? defn = mod.defns[typeDesc.typeName];
        if typeDesc.prefix == () && defn is s:TypeDefn {
            refs.push(defn);
        }
    }
    else if typeDesc != () {
        foreach var td in typeDescChildren(typeDesc) {
            addTypeDefnRefs(mod, refs, td);
        }
    }
}

function typeDescChildren(s:TypeDesc typeDesc) returns s:TypeDesc?[] {
    if typeDesc is s:BinaryTypeDesc {
        return typeDesc.tds;
    }
    if typeDesc is s:TupleTypeDesc {
        return [...typeDesc.members, typeDesc.rest];
    }
    if typeDesc is s:ArrayTypeDesc {
        return [typeDesc.member];
    }
    if typeDesc is s:MappingTypeDesc {
        s:TypeDesc|s:INCLUSIVE_RECORD_TYPE_DESC? rest = typeDesc.rest;
        s:TypeDesc?[] fields = from var f in typeDesc.fields ?: [] select f.typeDesc;
        return [...fields, rest is s:TypeDesc ? rest : ()];
    }
    if typeDesc is s:FunctionTypeDesc {
        return [...from var p in typeDesc.params select p.td, typeDesc.ret];
    }
    if typeDesc is s:ObjectTypeDesc {
        return from var m in typeDesc.members select m.td;
    }
    if typeDesc is s:UnaryTypeDesc {
        return [typeDesc.td];
    }
    if typeDesc is s:ErrorTypeDesc {
        return [typeDesc.detail];
    }
    if typeDesc is s:XmlSequenceTypeDesc {
        return [typeDesc.constituent];
    }
    if typeDesc is s:TableTypeDesc {
        return [typeDesc.row];
    }
    return [];
}

function resolveFunctionSignature(ModuleSymbols mod, s:FunctionDefn defn, s:Function func) returns t:FunctionSignature|ResolveTypeError {
    // JBUG doing this as a from/select panics if resolveSubsetTypeDesc returns an error
    // e.g.10-intersect/never2-e.bal
    t:SemType[] paramTypes = [];
    t:SemType? restParamType = ();
    foreach var x in func.params {
        if x.isRest {
            restParamType = check resolveSubsetTypeDesc(mod, defn, x.td);
            t:ListDefinition d = new;
            t:SemType arrTy = t:defineListTypeWrapped(d, mod.tc.env, rest = <t:SemType>restParamType, mut = t:CELL_MUT_NONE);
            paramTypes.push(arrTy);
        }
        else {
            paramTypes.push(check resolveSubsetTypeDesc(mod, defn, x.td));
        }
    }
    s:TypeDesc? retTy = func.typeDesc.ret;
    t:SemType ret = retTy != () ? check resolveSubsetTypeDesc(mod, defn, retTy) : t:NIL;
    return { paramTypes: paramTypes.cloneReadOnly(), returnType: ret, restParamType };
}

function resolveSubsetTypeDesc(ModuleSymbols mod, s:ModuleLevelDefn defn, s:TypeDesc typeDesc) returns t:SemType|ResolveTypeError {
    t:SemType ty = check resolveTypeDesc(mod, defn, 0, typeDesc);
    if t:isEmpty(mod.tc, ty) {
        // SUBSET never disallowed
        return err:semantic("intersection must not be empty", s:locationInDefn(defn, typeDesc.startPos));
    }
    return ty;
}

function resolveTypeDefn(ModuleSymbols mod, s:TypeDefn defn, int depth) returns t:SemType|ResolveTypeError {
    t:SemType? t = defn.semType;
    if t == () {
        if depth == defn.cycleDepth {
            return err:semantic(`invalid cycle detected for ${defn.name}`, s:defnLocation(defn));
        }
        defn.cycleDepth = depth;
        t:SemType s = check resolveTypeDesc(mod, defn, depth, defn.td);
        t = defn.semType;
        if t == () {
            defn.semType = s;
            defn.cycleDepth = -1;
            return s;
        }
        else {
            // This can happen with recursion
            // We use the first definition we produced
            // and throw away the others
            return t;
        }
    }
    else {
        return t;
    }
}

function resolveTypeDesc(ModuleSymbols mod, s:ModuleLevelDefn modDefn, int depth, s:TypeDesc typeDesc) returns t:SemType|ResolveTypeError {
    t:SemType ty = check resolveTypeSubsetTypeDesc(mod, modDefn, depth, typeDesc);
    if !mod.allowAllTypes {
        check validSubsetTypeDesc(modDefn, typeDesc, ty);
    }
    return ty;
}

// SUBSET compilation accepts only the type descriptors in the grammar of the subset
function validSubsetTypeDesc(s:ModuleLevelDefn modDefn, s:TypeDesc typeDesc, t:SemType ty) returns err:Unimplemented? {
    if typeDesc is s:BuiltinTypeDesc {
        if typeDesc.builtinTypeName !is s:SubsetBuiltinTypeName|"null" {
            return err:unimplemented("builtin-type", `type ${typeDesc.builtinTypeName} is not implemented`, s:locationInDefn(modDefn, typeDesc.startPos));
        }
    }
    else if typeDesc is s:MappingTypeDesc {
        foreach var { ro, opt, startPos, endPos } in typeDesc.fields ?: [] {
            if ro || opt {
                return err:unimplemented(opt ? "optional-field" : "readonly-field", (opt ? "optional" : "readonly") + " record field is not implemented", s:locationInDefn(modDefn, { startPos, endPos }));
            }
        }
    }
    else if typeDesc is s:ErrorTypeDesc|s:XmlSequenceTypeDesc|s:TableTypeDesc
            || (typeDesc is s:UnaryTypeDesc && typeDesc.op == "!")
            || (typeDesc is s:TypeDescRef && typeDesc.prefix != () && t:isSubtypeSimple(ty, t:XML)) {
        return err:unimplemented("type-desc", "unimplemented type descriptor", s:locationInDefn(modDefn, s:range(typeDesc)));
    }
}

function resolveTypeSubsetTypeDesc(ModuleSymbols mod, s:ModuleLevelDefn modDefn, int depth, s:TypeDesc typeDesc) returns t:SemType|ResolveTypeError {
    if typeDesc is s:BuiltinTypeDesc {
        return resolveBuiltinTypeDesc(mod.tc, typeDesc);
    }
    final t:Env env = mod.tc.env;
    if typeDesc is s:BinaryTypeDesc {
        // NB depth does not increase here
        t:SemType accumType = check resolveTypeDesc(mod, modDefn, depth, typeDesc.tds[0]);
        foreach int i in 1 ..< typeDesc.tds.length() {
            t:SemType next = check resolveTypeDesc(mod, modDefn, depth, typeDesc.tds[i]);
            if typeDesc.op == "|" {
                accumType = t:union(accumType, next);
            }
            else {
                accumType = t:intersect(accumType, next);
                // This can fail to detect that the intersection is empty when the env is not ready
                // (i.e. there's a recursive type still under construction).
                // To solve this, we would need to build a list of intersections to be checked later.
                // But this is very unlikely to be a problem in practice.
                if accumType == t:NEVER
                   || (accumType !is t:BasicTypeBitSet && env.isReady() && t:isEmpty(mod.tc, accumType)) {
                    return err:semantic("intersection must not be empty", s:locationInDefn(modDefn, typeDesc.opPos[i - 1]));
                }
            }
        }
        return check nonEmptyType(mod, modDefn, typeDesc, accumType);
    }
    // JBUG would like to use match patterns here. This cannot be done properly without fixing #33309
    if typeDesc is s:TupleTypeDesc {
        t:ListDefinition? defn = typeDesc.defn;
        if defn == () {
            t:ListDefinition d = new;
            typeDesc.defn = d;
            t:SemType[] members = from var x in typeDesc.members select check resolveTypeDesc(mod, modDefn, depth + 1, x);
            t:SemType rest = t:NEVER;
            s:TypeDesc? restTd = typeDesc.rest;
            if restTd != () {
                rest = check resolveTypeDesc(mod, modDefn, depth + 1, restTd);
            }
            return check nonEmptyType(mod, modDefn, typeDesc, t:defineListTypeWrapped(d, env, initial = members, rest = rest));
        }
        else {
            return check nonEmptyType(mod, modDefn, typeDesc, defn.getSemType(env));
        }
    } 
    if typeDesc is s:ObjectTypeDesc {
        t:ObjectDefinition? defn = typeDesc.defn;
        if defn == () {
            t:ObjectDefinition d = new;
            typeDesc.defn = d;
            t:Member[] members = [];
            string[] memberNames = [];
            foreach s:MemberDesc memberDesc in typeDesc.members {
                if memberNames.indexOf(memberDesc.name) != () {
                    return err:semantic(`duplicate member ${memberDesc.name}`, s:locationInDefn(modDefn, memberDesc.namePos));
                }
                memberNames.push(memberDesc.name);
                t:SemType valueTy = check resolveTypeDesc(mod, modDefn, depth + 1, memberDesc.td);
                "field"|"method" kind = memberDesc is s:FieldMemberDesc ? "field" : "method";
                members.push({ name: memberDesc.name, valueTy, kind });
            }
            return nonEmptyType(mod, modDefn, typeDesc, d.define(env, members));
        }
        return nonEmptyType(mod, modDefn, typeDesc, defn.getSemType(env));
    }
    if typeDesc is s:ArrayTypeDesc {
        t:ListDefinition? defn = typeDesc.defn;
        if defn == () {
            t:ListDefinition d = new;
            typeDesc.defn = d;
            t:SemType t = check resolveTypeDesc(mod, modDefn, depth + 1, typeDesc.member);
            foreach s:SimpleConstExpr? len in typeDesc.dimensions.reverse() {
                if len == () {
                    t = t:defineListTypeWrapped(d, env, rest = t);
                }
                else {
                    int length = check resolveConstExprForInt(mod, modDefn, len, "array length should be a non-negative integer constant");
                    t = t:defineListTypeWrapped(d, env, [t], length);
                }
            }
            return check nonEmptyType(mod, modDefn, typeDesc, t);
        }
        else {
            return check nonEmptyType(mod, modDefn, typeDesc, defn.getSemType(env));
        }
    }
    if typeDesc is s:MappingTypeDesc {
        t:MappingDefinition? defn = typeDesc.defn;
        if defn == () {
            t:MappingDefinition d = new;
            typeDesc.defn = d;
            // JBUG this panics if done with `from` and there's an error is resolveTypeDesc
            t:Field[] fields = [];
            s:FieldDesc[]? fieldDescs = typeDesc.fields;
            if fieldDescs != () {
                foreach var { name, typeDesc: fieldTypeDesc, ro, opt } in fieldDescs {
                    t:SemType ty = check resolveTypeDesc(mod, modDefn, depth + 1, fieldTypeDesc);
                    if ty == t:NEVER {
                        return err:semantic("record field can't be never", s:locationInDefn(modDefn, { startPos: fieldTypeDesc.startPos, endPos: fieldTypeDesc.endPos }));
                    }
                    fields.push({ name, ty, ro, opt });
                }
                map<s:FieldDesc> fieldsByName = {};
                foreach var fd in fieldDescs {
                    if fieldsByName[fd.name] != () {
                        return err:semantic(`duplicate field ${fd.name}`, s:locationInDefn(modDefn, fd.startPos));
                    }
                    fieldsByName[fd.name] = fd;
                }
            }
            s:TypeDesc|s:INCLUSIVE_RECORD_TYPE_DESC? restTd = typeDesc.rest;
            t:SemType rest;
            if restTd is s:TypeDesc {
                rest = check resolveTypeDesc(mod, modDefn, depth + 1, restTd);
            }
            else if restTd == s:INCLUSIVE_RECORD_TYPE_DESC {
                rest = t:createAnydata(mod.tc);
            }
            else {
                rest = t:NEVER;
            }
            return check nonEmptyType(mod, modDefn, typeDesc, t:defineMappingTypeWrapped(d, env, fields, rest));
        }
        else {
            return check nonEmptyType(mod, modDefn, typeDesc, defn.getSemType(env));
        }
    }
    if typeDesc is s:TypeDescRef {
        string? prefix = typeDesc.prefix;
        if prefix == () {
            s:ModuleLevelDefn? defn = mod.defns[typeDesc.typeName];
            if defn == () {
                return err:semantic(`reference to undefined type ${typeDesc.typeName}`, s:qNameLocationInDefn(modDefn, typeDesc.qNamePos));
            }
            else if defn is s:TypeDefn {
                return check resolveTypeDefn(mod, defn, depth);
            }
            else if defn is s:ConstDefn {
                var [t, _] = check resolveConstDefn(mod, defn);
                return t;
            }
            return err:semantic(`reference to non-type ${typeDesc.typeName} in type-descriptor`, s:qNameLocationInDefn(modDefn, typeDesc.qNamePos));
        }
        else {
            ExportedDefn? defn = (check lookupPrefix(mod, modDefn, prefix, typeDesc.startPos)).defns[typeDesc.typeName];
            if defn is t:SemType {
                return defn;
            }
            else if defn is s:ResolvedConst {
                return defn[0];
            }
            else {
                string qName = prefix + ":" + typeDesc.typeName;
                d:Location loc = s:qNameLocationInDefn(modDefn, typeDesc.qNamePos);
                if defn == () {
                    return err:semantic(`no public definition of ${qName}`, loc=loc);
                }
                else {
                    return err:semantic(`reference to a function ${qName} where a type is required`, loc=loc);
                }
            }
        }
    }
    if typeDesc is s:SingletonTypeDesc {
        var  [ty, _] =  check resolveConstExpr(mod, modDefn, typeDesc.valueExpr, ());
        return ty;
    }
    if typeDesc is s:UnaryTypeDesc && typeDesc.op != "!" {
        if typeDesc.op == "?" {
            t:SemType ty = check resolveTypeDesc(mod, modDefn, depth, typeDesc.td);
            return t:union(ty, t:NIL);
        }
        return resolveTypeDesc(mod, modDefn, depth + 1, typeDesc.td);
    }
    if typeDesc is s:FunctionTypeDesc {
        t:FunctionDefinition? defn = typeDesc.defn;
        if defn == () {
            t:FunctionDefinition d = new;
            typeDesc.defn = d;
            s:TypeDesc[] a = [];
            t:SemType rest = t:NEVER;
            foreach var arg in typeDesc.params {
                if arg.isRest {
                    rest = check resolveTypeDesc(mod, modDefn, depth + 1, arg.td);
                }
                else {
                    a.push(arg.td);
                }
            }
            t:SemType[] args = from var x in a select check resolveTypeDesc(mod, modDefn, depth + 1, x);
            s:TypeDesc? retTy = typeDesc.ret;
            t:SemType ret = retTy != () ? check resolveTypeDesc(mod, modDefn, depth + 1, retTy) : t:NIL;
            return d.define(env, t:defineListTypeWrapped(new(), env, args, rest=rest, mut=t:CELL_MUT_NONE), ret);
        }
        else {
            return defn.getSemType(env);
        }
    }
    if typeDesc is s:ErrorTypeDesc {
        return t:errorDetail(check resolveTypeDesc(mod, modDefn, depth, typeDesc.detail));
    }
    if typeDesc is s:UnaryTypeDesc && typeDesc.op == "!" {
        t:SemType ty = check resolveTypeDesc(mod, modDefn, depth, typeDesc.td);
        return t:complement(ty);
    }
    if typeDesc is s:XmlSequenceTypeDesc {
        t:SemType t = check resolveTypeDesc(mod, modDefn, depth, typeDesc.constituent);
        
        if !t:isSubtypeSimple(t, t:XML) {
            d:Location loc =  d:location(modDefn.part.file, typeDesc.pos);
            return err:semantic("type parameter for xml is not a subtype of xml", loc=loc);
        }
        return t:xmlSequence(t);
    }
    if typeDesc is s:TableTypeDesc {
        t:SemType t = check resolveTypeDesc(mod, modDefn, depth, typeDesc.row);
        
        // Ensure the parameter type of table is a subtype of MAPPING
        if !t:isSubtypeSimple(t, t:MAPPING) {
            d:Location loc =  d:location(modDefn.part.file, { startPos: typeDesc.startPos, endPos: typeDesc.endPos });
            return err:semantic("type parameter for table is not a record", loc=loc);
        }
        return t:tableContaining(env, t);
    }
    panic error("unimplemented type-descriptor");
}

function nonEmptyType(ModuleSymbols mod, s:ModuleLevelDefn modDefn, s:TypeDesc typeDesc, t:SemType semType) returns t:SemType|ResolveTypeError {
    if !mod.tc.env.isReady() {
        mod.deferredEmptinessChecks.push({ semType, modDefn, td: typeDesc });
    }
    else {
        check nonEmptyTypeNoDefer(mod, semType, modDefn, typeDesc);
    }
    return semType;
}

function resolveBuiltinTypeDesc(t:Context tc, s:BuiltinTypeDesc typeDesc) returns t:SemType {
    match typeDesc.builtinTypeName {
        "any" => { return t:ANY; }
        "anydata" => { return t:createAnydata(tc); }
        "boolean" => { return t:BOOLEAN; }
        "byte" => { return t:BYTE; }
        "decimal" => { return t:DECIMAL; }
        "error" => { return t:ERROR; }
        "float" => { return t:FLOAT; }
        "function" => { return t:FUNCTION; }
        "handle" => { return t:HANDLE; }
        "int" => { return t:INT; }
        "json" => { return t:createJson(tc); }
        "never" => { return t:NEVER; }
        "null" => { return t:NIL; }
        "readonly" => { return t:VAL_READONLY; }
        "string" => { return t:STRING; }
        "typedesc" => { return t:TYPEDESC; }
        "xml" => { return t:XML; }
    }
    panic err:impossible("unreachable in resolveBuiltinTypeDesc");
}
