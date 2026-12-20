---- MODULE Contract ----
\* sync: 1bbfcd18b290cde961a4050ee42f13a33a4b4b62
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@1bbfcd1
\* anchor accepted: verification/model.k:5@1bbfcd1
\* anchor post: verification/model.k:5@1bbfcd1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {4,6}
Observed == {4,6}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@1bbfcd1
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
