---- MODULE Contract ----
\* sync: ac3269b0066c62f89fc6398812cb5f5cc3fb476c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@ac3269b
\* anchor accepted: verification/model.k:5@ac3269b
\* anchor post: verification/model.k:5@ac3269b
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6}
Observed == {2,4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@ac3269b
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
