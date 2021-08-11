// Implementation specific to basic type float.

type FloatSubtype readonly & record {|
    boolean allowed;
    float[] values;
|};

public function floatConst(float value) returns SemType {
    FloatSubtype st = { allowed: true, values: [value] };
    return uniformSubtype(UT_FLOAT, st);
}

// XXX duplicates the logic in string.bal, can we generify ?
function floatSubtypeContains(SubtypeData d, float f) returns boolean {
    if d is boolean {
        return d;
    }
    FloatSubtype v = <FloatSubtype>d;
    return v.values.indexOf(f) != () ? v.allowed : !v.allowed;
}

function floatSubtypeUnion(SubtypeData d1, SubtypeData d2) returns SubtypeData {
    EnumerableSubtype union = { allowed: false, values: [] };
    enumerableSubtypeUnion(d1, d2, union);
    return checkpanic union.cloneWithType(StringSubtype);
}

function floatSubtypeIntersect(SubtypeData d1, SubtypeData d2) returns SubtypeData {
    EnumerableSubtype intersect = { allowed: false, values: [] };
    enumerableSubtypeIntersect(d1, d2, intersect);
    return checkpanic intersect.cloneWithType(StringSubtype);
}

function floatSubtypeDiff(SubtypeData d1, SubtypeData d2) returns SubtypeData {
    return floatSubtypeIntersect(d1, floatSubtypeComplement(d2));
}

function floatSubtypeComplement(SubtypeData d) returns SubtypeData {
    FloatSubtype s = <FloatSubtype>d;
    return createFloatSubtype(!s.allowed, s.values);
}

function createFloatSubtype(boolean allowed, float[] values) returns SubtypeData {
    if values.length() == 0 {
        return !allowed;
    }
    FloatSubtype res = { allowed, values: values.cloneReadOnly() };
    return res;
}

final UniformTypeOps floatOps = {
    union: floatSubtypeUnion,
    intersect: floatSubtypeIntersect,
    diff: floatSubtypeDiff,
    complement: floatSubtypeComplement,
    // Empty float sets don't use subtype representation.
    isEmpty: notIsEmpty
};
