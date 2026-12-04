; Models of the code that builds and reads tagged values (docs/rtvalue.md).
; Each definition has the name of the C or Ballerina function or macro it models,
; or a comment naming it; C is in runtime/, Ballerina in compiler/modules/nback/.
; Constants come from consts.smt2, which consts.c generates from the code.

(define-sort Word () (_ BitVec 64))
(define-sort Heap () (Array Word Word))
(define-sort String7 () (_ BitVec 56))
(define-fun ZERO () Word (_ bv0 64))
(define-fun ONE () Word (_ bv1 64))
(define-fun ONES () Word (bvnot ZERO))

; Addresses: malloc (alloc.c _bal_alloc) and the compiler's globals (addGlobal with align = 8)
; are 8-byte aligned, and user-space addresses on x86-64 and arm64 are below 2^48.
(define-fun heapPtr ((p Word)) Bool
  (and (= ((_ extract 2 0) p) #b000) (= ((_ extract 63 48) p) #x0000)))

; LLVM semantics
(define-fun ptrmask ((p Word) (mask Word)) Word (bvand p mask))
(define-fun gepI8 ((base Word) (offset Word)) Word (bvadd base offset))

; Bit-scan builtins, by binary search; spec.smt2 proves them against their definitions.
(define-fun clz64 ((x Word)) Word
  (let ((a (ite (= ((_ extract 63 32) x) #x00000000) (_ bv32 64) ZERO)))
  (let ((x (bvshl x a)))
  (let ((b (ite (= ((_ extract 63 48) x) #x0000) (_ bv16 64) ZERO)))
  (let ((x (bvshl x b)))
  (let ((c (ite (= ((_ extract 63 56) x) #x00) (_ bv8 64) ZERO)))
  (let ((x (bvshl x c)))
  (let ((d (ite (= ((_ extract 63 60) x) #x0) (_ bv4 64) ZERO)))
  (let ((x (bvshl x d)))
  (let ((e (ite (= ((_ extract 63 62) x) #b00) (_ bv2 64) ZERO)))
  (let ((x (bvshl x e)))
  (let ((f (ite (= ((_ extract 63 63) x) #b0) ONE ZERO)))
    (bvadd a b c d e f)))))))))))))

(define-fun ctz64 ((x Word)) Word
  (let ((a (ite (= ((_ extract 31 0) x) #x00000000) (_ bv32 64) ZERO)))
  (let ((x (bvlshr x a)))
  (let ((b (ite (= ((_ extract 15 0) x) #x0000) (_ bv16 64) ZERO)))
  (let ((x (bvlshr x b)))
  (let ((c (ite (= ((_ extract 7 0) x) #x00) (_ bv8 64) ZERO)))
  (let ((x (bvlshr x c)))
  (let ((d (ite (= ((_ extract 3 0) x) #x0) (_ bv4 64) ZERO)))
  (let ((x (bvlshr x d)))
  (let ((e (ite (= ((_ extract 1 0) x) #b00) (_ bv2 64) ZERO)))
  (let ((x (bvlshr x e)))
  (let ((f (ite (= ((_ extract 0 0) x) #b0) ONE ZERO)))
    (bvadd a b c d e f)))))))))))))

; __builtin_clz on a 32-bit unsigned argument
(define-fun clz32 ((x Word)) Word (bvsub (clz64 x) (_ bv32 64)))

; balrt.h

; (uint64_t)tag << TAG_SHIFT
(define-fun shiftedTag ((tag Word)) Word (bvshl tag TAG_SHIFT))

(define-fun getTag ((p Word)) Word (bvand (bvlshr p TAG_SHIFT) TAG_MASK))

(define-fun taggedToBoolean ((p Word)) Word (bvand p ONE))

(define-fun taggedToPtr ((p Word)) Word (ptrmask p (bvand POINTER_MASK ALIGN_MASK)))

(define-fun taggedToPtrExact ((p Word)) Word (ptrmask p (bvor (bvand POINTER_MASK ALIGN_MASK) EXACT_FLAG)))

(define-fun ptrAddFlags ((p Word) (flags Word)) Word (bvor p flags))

(define-fun ptrAddShiftedTag ((p Word) (shiftedTag Word)) Word (bvor p shiftedTag))

(define-fun floatToTagged ((p Word)) Word (ptrAddShiftedTag p (shiftedTag TAG_FLOAT)))

; IMMEDIATE_INT_TRUNCATE
(define-fun immediateIntTruncate ((n Word)) Word (bvand n (bvsub (bvshl ONE TAG_SHIFT) ONE)))

; The range test in intToTagged
(define-fun immediateInt ((n Word)) Bool (and (bvsge n IMMEDIATE_INT_MIN) (bvsle n IMMEDIATE_INT_MAX)))

; p is what _bal_alloc returns when n is not immediate.
(define-fun intToTagged ((n Word) (p Word)) Word
  (ite (immediateInt n)
       (bvor (immediateIntTruncate n) IMMEDIATE_FLAG (shiftedTag TAG_INT))
       (ptrAddShiftedTag p (shiftedTag TAG_INT))))

(define-fun taggedToInt ((h Heap) (p Word)) Word
  (ite (distinct (bvand p IMMEDIATE_FLAG) ZERO)
       (bvashr (bvshl (bvand p POINTER_MASK) (_ bv8 64)) (_ bv8 64))
       (select h (taggedToPtr p))))

; taggedPtrEq, and _bal_exact_eq (eq_inline.c), for nil, boolean and int
(define-fun taggedPtrEqSimple ((h Heap) (tp1 Word) (tp2 Word)) Bool
  (or (= tp1 tp2)
      (and (= (getTag tp1) (getTag tp2))
           (= (getTag tp1) TAG_INT)
           (= (select h (taggedToPtr tp1)) (select h (taggedToPtr tp2))))))

; taggedStringEqual, when one of the strings is immediate
(define-fun taggedStringEqualImmediate ((tp1 Word) (tp2 Word)) Bool (= tp1 tp2))

; memberTypeContainsTagged, for a member type that is a bit set (memberType & 1)
(define-fun memberTypeContainsTagged ((memberType Word) (p Word)) Bool
  (distinct (bvand memberType (bvshl ONE (bvadd ONE (bvand (getTag p) UT_MASK)))) ZERO))

; The int flag that complexTypeContainsTagged and complexTypeUniformSubtypeData test against all and some
(define-fun complexTypeFlag ((p Word)) (_ BitVec 32)
  (bvshl #x00000001 ((_ extract 31 0) (bvand (getTag p) UT_MASK))))

; bits & 0xFF, as in immediateStringLength and taggedStringIsChar
(define-fun loByte ((bits Word)) Word (bvand bits #x00000000000000ff))

; immediateStringLength returns both lengths
(define-fun immediateStringLengthBytes ((bits Word)) Word
  (let ((lo (loByte bits)))
    (ite (= lo #x00000000000000ff)
         ZERO
         (ite (distinct (bvand lo #x0000000000000080) ZERO)
              (bvsub (clz32 (bvand (bvnot lo) #x00000000000000ff)) (_ bv24 64))
              (bvsub (_ bv8 64) (bvlshr (clz64 (bvand (bvnot bits) (bvsub (bvshl ONE (_ bv56 64)) ONE))) (_ bv3 64)))))))

(define-fun immediateStringLengthCodePoints ((bits Word)) Word
  (let ((lo (loByte bits)))
    (ite (= lo #x00000000000000ff)
         ZERO
         (ite (distinct (bvand lo #x0000000000000080) ZERO)
              ONE
              (immediateStringLengthBytes bits)))))

(define-fun taggedStringIsChar ((bits Word)) Bool
  (and (distinct (bvand bits IMMEDIATE_FLAG) ZERO)
       (let ((lo (loByte bits)))
         (ite (distinct (bvand lo #x0000000000000080) ZERO)
              (distinct lo #x00000000000000ff)
              (= (bvor bits (bvnot POINTER_MASK) #x00000000000000ff) ONES)))))

; string.c

(define-fun stringAllocIsSmall ((lengthInBytes Word) (lengthInCodePoints Word)) Bool
  (or (= lengthInCodePoints ONE) (and (= lengthInCodePoints lengthInBytes) (bvule lengthInBytes (_ bv7 64)))))

(define-fun stringAllocIsMedium ((lengthInBytes Word)) Bool (bvule lengthInBytes #x000000000000ffff))

; Small strings: _bal_string_alloc returns the address of the tagged pointer, and the caller
; writes the n bytes of s over its 0xFF padding (little-endian).
(define-fun stringAllocSmall ((s String7) (n Word)) Word
  (let ((init (bvor IMMEDIATE_FLAG (shiftedTag TAG_STRING) (bvsub (bvshl ONE (_ bv56 64)) ONE)))
        (keep (bvshl ONES (bvmul n (_ bv8 64)))))
    (bvor (bvand init keep) (bvand ((_ zero_extend 8) s) (bvnot keep)))))

(define-fun stringAllocMedium ((p Word)) Word (ptrAddFlags p (shiftedTag TAG_STRING)))

(define-fun stringAllocLarge ((p Word)) Word (ptrAddFlags p (bvor (shiftedTag TAG_STRING) STRING_LARGE_FLAG)))

(define-fun stringCmpImmediate ((bits1 Word) (bits2 Word)) Word
  (let ((shift (bvand (ctz64 (bvxor bits1 bits2)) (bvnot (_ bv7 64)))))
  (let ((byte1 (loByte (bvlshr bits1 shift)))
        (byte2 (loByte (bvlshr bits2 shift))))
    (ite (bvult byte1 byte2)
         (ite (= byte2 #x00000000000000ff) ONE ONES)
         (ite (= byte1 #x00000000000000ff) ONES ONE)))))

; decimal.c createDecimal
(define-fun createDecimal ((p Word)) Word (ptrAddFlags p (shiftedTag TAG_DECIMAL)))

; error.c _bal_error_construct
(define-fun errorConstruct ((p Word)) Word (ptrAddFlags p (shiftedTag TAG_ERROR)))

; list.c _bal_list_filler_create
(define-fun listFillerCreate ((p Word)) Word (ptrAddFlags p (bvor (shiftedTag TAG_LIST) EXACT_FLAG)))

; mapping.c _bal_mapping_construct
(define-fun mappingConstruct ((p Word)) Word (ptrAddFlags p (bvor (shiftedTag TAG_MAPPING) EXACT_FLAG)))

; function_inline.c _bal_function_is_closure
(define-fun functionIsClosure ((fp Word)) Bool (distinct (bvand fp FUNCTION_CLOSURE_FLAG) ZERO))

; tagged_inline.c

(define-fun taggedClearExactAny ((p Word)) Word
  (ite (= (ptrmask p IMMEDIATE_FLAG) ZERO) (ptrmask p (bvnot EXACT_FLAG)) p))

(define-fun taggedClearExactPtr ((p Word)) Word (ptrmask p (bvnot EXACT_FLAG)))

(define-fun taggedMemberClearExactAny ((structure Word) (member Word)) Word
  (let ((mask (bvor structure (bvnot EXACT_FLAG))))
    (ite (= (ptrmask member IMMEDIATE_FLAG) ZERO) (ptrmask member mask) member)))

; structure_inline.c _bal_structure_exactify; tidMatch is mp->desc->tid == *tidPtr
(define-fun structureExactify ((p Word) (tidMatch Bool)) Word
  (ite (and (= (taggedToPtr p) (taggedToPtrExact p)) tidMatch) (bvadd p EXACT_FLAG) p))

; compiler/modules/nback

(define-fun constNilTaggedPtr () Word ZERO)

; build.bal; only used when IMMEDIATE_INT_MIN <= value <= IMMEDIATE_INT_MAX
(define-fun buildImmediateTaggedInt ((value Word)) Word
  (gepI8 constNilTaggedPtr (bvor (bvor NB_FLAG_IMMEDIATE NB_TAG_INT) (bvand (bvsub (bvshl ONE NB_TAG_SHIFT) ONE) value))))

; scaffold.bal isIntConstrainedToImmediate, for a single value
(define-fun nbImmediateInt ((n Word)) Bool (and (bvsle NB_IMMEDIATE_INT_MIN n) (bvsle n NB_IMMEDIATE_INT_MAX)))

; build.bal; also buildConstDecimal, addStringDefn, addFunctionValueDefn,
; buildClosure (function.bal), buildListConstruct (structure.bal), buildListConstFiller (init.bal)
(define-fun buildTaggedPtr ((mem Word) (tag Word)) Word (gepI8 mem tag))

(define-fun buildTestTag ((tagged Word) (tag Word) (mask Word)) Bool (= (bvand tagged mask) tag))

(define-fun buildHasTag ((tagged Word) (tag Word)) Bool (buildTestTag tagged tag NB_TAG_MASK))

; typeTest.bal, when bitSet has more than one bit
(define-fun buildHasTagInSet ((tagged Word) (bitSet (_ BitVec 32))) Bool
  (distinct (bvand (bvshl ONE (bvlshr (bvand tagged NB_TAG_MASK) NB_TAG_SHIFT)) ((_ zero_extend 32) bitSet)) ZERO))

; init.bal getMemberType, for a BasicTypeBitSet
(define-fun getMemberType ((bitSet (_ BitVec 32))) Word
  (bvor (bvshl ((_ zero_extend 32) bitSet) ONE) ONE))

; types.bal
(define-fun buildTaggedBoolean ((value (_ BitVec 1))) Word
  (gepI8 constNilTaggedPtr (bvor ((_ zero_extend 63) value) NB_TAG_BOOLEAN)))

(define-fun buildUntagBoolean ((tagged Word)) (_ BitVec 1) ((_ extract 0 0) tagged))

; basic.bal
(define-fun buildUntagPointer ((tagged Word)) Word (ptrmask tagged NB_POINTER_MASK))

; build.bal
(define-fun buildIsExact ((tagged Word)) Bool (distinct (ptrmask tagged NB_FLAG_EXACT) ZERO))

; scaffold.bal; Ballerina ints are signed
(define-fun isSmallString ((nCodePoints Word) (nBytes Word)) Bool
  (or (= nCodePoints ONE) (and (= nBytes nCodePoints) (bvsle nBytes (_ bv7 64)))))

; scaffold.bal addStringDefn, choosing between medium and large
(define-fun addStringDefnIsMedium ((nBytes Word)) Bool (bvsle nBytes #x000000000000ffff))

; scaffold.bal addStringDefn, small string: byte i is bytes[i], or 0xFF from nBytes on
(define-fun byteAt ((s String7) (i Word)) Word
  (loByte (bvlshr ((_ zero_extend 8) s) (bvmul i (_ bv8 64)))))

(define-fun encodedByte ((s String7) (nBytes Word) (i Word)) Word
  (bvshl (ite (bvult i nBytes) (byteAt s i) #x00000000000000ff) (bvmul i (_ bv8 64))))

(define-fun addStringDefnSmall ((s String7) (nBytes Word)) Word
  (gepI8 constNilTaggedPtr
         (bvor (encodedByte s nBytes (_ bv0 64)) (encodedByte s nBytes (_ bv1 64)) (encodedByte s nBytes (_ bv2 64))
               (encodedByte s nBytes (_ bv3 64)) (encodedByte s nBytes (_ bv4 64)) (encodedByte s nBytes (_ bv5 64))
               (encodedByte s nBytes (_ bv6 64)) NB_FLAG_IMMEDIATE NB_TAG_STRING)))
