---- MODULE Contract ----
\* sync: 40a2c8936f68f5f5d754aa8c0949271cbe73c688
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:6@40a2c89
\* anchor accepted: verification/model.k:6@40a2c89
\* anchor post: verification/model.k:6@40a2c89
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,5,6,7,8,9,10,11,12}
Observed == {4,5,6,7,8,9,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:6@40a2c89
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
