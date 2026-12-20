---- MODULE Contract ----
\* sync: 5a2752b84faf248feec7f1a1ed83b95229b4c6f4
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@5a2752b
\* anchor accepted: verification/model.k:5@5a2752b
\* anchor post: verification/model.k:5@5a2752b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32}
Observed == {2,4,6,8,10,12,14,16,18,20,22,24,26,28,30,32}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@5a2752b
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
