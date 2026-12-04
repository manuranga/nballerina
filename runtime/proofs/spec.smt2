; What the encodings are meant to represent

; A string of at most 7 bytes: byte i of s is at bits 8i+7..8i (byteAt), and only the first nBytes count.
; For well-formed UTF-8, isSmallString (scaffold.bal) and _bal_string_alloc (string.c) accept exactly these:
; one code point, or up to 7 ASCII code points.
(define-fun continuationByte ((b Word)) Bool (= (bvand b #x00000000000000c0) #x0000000000000080))

(define-fun oneCodePoint ((s String7) (nBytes Word)) Bool
  (let ((b0 (byteAt s (_ bv0 64))) (b1 (byteAt s (_ bv1 64))) (b2 (byteAt s (_ bv2 64))) (b3 (byteAt s (_ bv3 64))))
    (or (and (= nBytes (_ bv1 64)) (bvult b0 #x0000000000000080))
        (and (= nBytes (_ bv2 64)) (= (bvand b0 #x00000000000000e0) #x00000000000000c0) (continuationByte b1))
        (and (= nBytes (_ bv3 64)) (= (bvand b0 #x00000000000000f0) #x00000000000000e0) (continuationByte b1) (continuationByte b2))
        (and (= nBytes (_ bv4 64)) (= (bvand b0 #x00000000000000f8) #x00000000000000f0) (continuationByte b1) (continuationByte b2) (continuationByte b3)))))

(define-fun asciiByte ((s String7) (nBytes Word) (i Word)) Bool
  (=> (bvult i nBytes) (bvult (byteAt s i) #x0000000000000080)))

(define-fun ascii ((s String7) (nBytes Word)) Bool
  (and (bvule nBytes (_ bv7 64))
       (asciiByte s nBytes (_ bv0 64)) (asciiByte s nBytes (_ bv1 64)) (asciiByte s nBytes (_ bv2 64)) (asciiByte s nBytes (_ bv3 64))
       (asciiByte s nBytes (_ bv4 64)) (asciiByte s nBytes (_ bv5 64)) (asciiByte s nBytes (_ bv6 64))))

(define-fun smallString ((s String7) (nBytes Word) (nCodePoints Word)) Bool
  (or (and (= nCodePoints ONE) (oneCodePoint s nBytes))
      (and (= nCodePoints nBytes) (ascii s nBytes))))

(define-fun sameByte ((s1 String7) (s2 String7) (n Word) (i Word)) Bool
  (=> (bvult i n) (= (byteAt s1 i) (byteAt s2 i))))

(define-fun sameString ((s1 String7) (n1 Word) (s2 String7) (n2 Word)) Bool
  (and (= n1 n2)
       (sameByte s1 s2 n1 (_ bv0 64)) (sameByte s1 s2 n1 (_ bv1 64)) (sameByte s1 s2 n1 (_ bv2 64)) (sameByte s1 s2 n1 (_ bv3 64))
       (sameByte s1 s2 n1 (_ bv4 64)) (sameByte s1 s2 n1 (_ bv5 64)) (sameByte s1 s2 n1 (_ bv6 64))))

; Byte order is code point order for UTF-8, so this is Ballerina's string order.
(define-fun lexStep ((s1 String7) (n1 Word) (s2 String7) (n2 Word) (i Word) (rest Bool)) Bool
  (ite (and (bvult i n1) (bvult i n2))
       (ite (= (byteAt s1 i) (byteAt s2 i)) rest (bvult (byteAt s1 i) (byteAt s2 i)))
       (bvult n1 n2)))

(define-fun lexLess ((s1 String7) (n1 Word) (s2 String7) (n2 Word)) Bool
  (lexStep s1 n1 s2 n2 (_ bv0 64)
  (lexStep s1 n1 s2 n2 (_ bv1 64)
  (lexStep s1 n1 s2 n2 (_ bv2 64)
  (lexStep s1 n1 s2 n2 (_ bv3 64)
  (lexStep s1 n1 s2 n2 (_ bv4 64)
  (lexStep s1 n1 s2 n2 (_ bv5 64)
  (lexStep s1 n1 s2 n2 (_ bv6 64) (bvult n1 n2)))))))))

; A list, mapping or function: as constructed (exact), or with the exact bit cleared
(define-fun structure ((t Word) (constructed Word)) Bool
  (or (= t constructed) (= t (taggedClearExactPtr constructed))))

; t is a value of basic type bt, as built by any constructor in the runtime or in generated code.
; The other arguments are the constructors' inputs; a boxed int n is stored at p in h.
; There are no constructors for the other basic types yet.
(define-fun value ((h Heap) (t Word) (bt Word) (n Word) (p Word) (b (_ BitVec 1)) (s String7) (nBytes Word) (nCodePoints Word)) Bool
  (and (heapPtr p)
       (or (and (= bt TAG_NIL) (= t NIL))
           (and (= bt TAG_BOOLEAN) (or (= t TAGGED_FALSE) (= t TAGGED_TRUE) (= t (buildTaggedBoolean b))))
           (and (= bt TAG_INT) (or (and (= t (intToTagged n p)) (or (immediateInt n) (= (select h p) n)))
                                   (and (= t (buildImmediateTaggedInt n)) (nbImmediateInt n))))
           (and (= bt TAG_FLOAT) (= t (floatToTagged p)))
           (and (= bt TAG_DECIMAL) (or (= t (createDecimal p)) (= t (buildTaggedPtr p NB_TAG_DECIMAL))))
           (and (= bt TAG_STRING) (or (and (smallString s nBytes nCodePoints)
                                           (or (= t (stringAllocSmall s nBytes)) (= t (addStringDefnSmall s nBytes))))
                                      (= t (stringAllocMedium p))
                                      (= t (stringAllocLarge p))
                                      (= t (buildTaggedPtr p (bvor NB_TAG_STRING NB_STRING_VARIANT_MEDIUM)))
                                      (= t (buildTaggedPtr p (bvor NB_TAG_STRING NB_STRING_VARIANT_LARGE)))))
           (and (= bt TAG_ERROR) (= t (errorConstruct p)))
           (and (= bt TAG_FUNCTION) (or (structure t (buildTaggedPtr p (bvor NB_TAG_FUNCTION NB_FUNCTION_VARIANT_NON_CAPTURING NB_FLAG_EXACT)))
                                        (structure t (buildTaggedPtr p (bvor NB_TAG_FUNCTION NB_FUNCTION_VARIANT_CAPTURING NB_FLAG_EXACT)))))
           (and (= bt TAG_LIST) (or (structure t (listFillerCreate p))
                                    (structure t (buildTaggedPtr p (bvor NB_TAG_LIST NB_FLAG_EXACT)))))
           (and (= bt TAG_MAPPING) (structure t (mappingConstruct p))))))

(define-fun isStructure ((bt Word)) Bool (or (= bt TAG_LIST) (= bt TAG_MAPPING) (= bt TAG_FUNCTION)))
