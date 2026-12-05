// Mutable members are covariant but do not distribute over union
// @type LS < LU
type LU (int|string)[1];
type LS [int]|[string];

// The length of a list is part of its shape
// @type IS = ISAll
type IS (int|string)[];
type ISAll []|[int|string, (int|string)...];

// A mutable optional field may be removed later
// @type ROSplit < RO
type RO record {| int a?; |};
type ROSplit record {| int a; |}|record {||};

// A field that can only be absent is no field
// @type MN = REmpty
// @type RNone = REmpty
type MN map<never>;
type REmpty record {||};
type RNone record {| int a?; |} & record {| string a?; |};

// A readonly field has the intersection of readonly and its type
// @type RF = RFRo
// @type RF < READONLY
type RF record {| readonly int[] a; |};
type RFRo record {| readonly (readonly & int[]) a; |};
type READONLY readonly;

// Fields of an error detail are readonly
// @type E = ERo
type E error<record {| int[] a; |}>;
type ERo error<record {| readonly int[] a; |}>;

// Text items are never adjacent, and xml:Text includes the empty sequence
// @type XT = XSeqT
type XT xml:Text;
type XSeqT xml<xml:Text>;

// The zeros have the same shape, and so do decimals that differ only in precision
// @type FZ = FNZ
// @type D1 = D100
type FZ 0.0;
type FNZ -0.0;
type D1 1.0d;
type D100 1.00d;

// string:Char is the strings of one code point
// @type C = CAB
type C "a"|"b";
type CAB string:Char & ("a"|"b"|"cd");

// Every object has every member
// @type O < OTop
// @type O <> OM
type OTop object {};
type O object { public int a; };
type OM object { public function a() returns int; };
