type Diagnostic readonly & record {|
    int line;
    string message;
|};

// Root, the start symbol, is not reported as unused.
function lint(string root, Production[] prods, map<Rhs> base) returns Diagnostic[] {
    Diagnostic[] diags = [];
    map<true> defined = {};
    map<true> referenced = {};
    foreach Production p in prods {
        if defined.hasKey(p.name) {
            diags.push({ line: p.line, message: string `duplicate definition of ${p.name}` });
        }
        defined[p.name] = true;
    }
    foreach Production p in prods {
        foreach string name in refs(p.rhs) {
            if !defined.hasKey(name) && !base.hasKey(name) {
                diags.push({ line: p.line, message: string `undefined ${name} in ${p.name}` });
            }
            if name != p.name {
                referenced[name] = true;
            }
        }
    }
    foreach Production p in prods {
        if p.name != root && !referenced.hasKey(p.name) {
            diags.push({ line: p.line, message: string `unused ${p.name}` });
        }
    }
    return diags;
}

// Names that prods references but takes from the base.
function inherited(Production[] prods, map<Rhs> base) returns string[] {
    map<true> defined = map from Production p in prods select [p.name, true];
    map<true> names = {};
    foreach Production p in prods {
        foreach string name in refs(p.rhs) {
            if !defined.hasKey(name) && base.hasKey(name) {
                names[name] = true;
            }
        }
    }
    return names.keys().sort();
}

function refs(Rhs rhs) returns string[] {
    return from Rhs s in subterms(rhs) where s is Ref select s.name;
}

// Returns rhs and all the terms in it.
function subterms(Rhs rhs) returns Rhs[] {
    Rhs[] children = [];
    if rhs is Seq {
        children = rhs.members;
    }
    else if rhs is Choice {
        children = rhs.alternatives;
    }
    else if rhs is Option|Repeat|Complement {
        children = [rhs.body];
    }
    else if rhs is Difference {
        children = [rhs.body, rhs.except];
    }
    return [rhs, ...from Rhs c in children from Rhs s in subterms(c) select s];
}

// Later productions override earlier ones with the same name.
function definitions(Production[] prods, map<Rhs> base = {}) returns map<Rhs> {
    map<Rhs> defs = base.clone();
    foreach Production p in prods {
        defs[p.name] = p.rhs;
    }
    return defs;
}
