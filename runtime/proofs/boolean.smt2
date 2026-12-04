; Booleans are immediate: the Z bit is the value.

(declare-const b (_ BitVec 1))

(push)
(echo "buildTaggedBoolean gives TAGGED_FALSE and TAGGED_TRUE")
(check-sat)
(assert (not (and (= (buildTaggedBoolean #b0) TAGGED_FALSE) (= (buildTaggedBoolean #b1) TAGGED_TRUE))))
(check-sat)
(pop)

(push)
(echo "buildUntagBoolean and taggedToBoolean undo buildTaggedBoolean")
(check-sat)
(assert (not (and (= (buildUntagBoolean (buildTaggedBoolean b)) b)
                  (= (taggedToBoolean (buildTaggedBoolean b)) ((_ zero_extend 63) b)))))
(check-sat)
(pop)
