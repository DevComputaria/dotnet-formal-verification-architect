---- MODULE SettlementProtocol ----
EXTENDS Naturals
CONSTANTS Transactions, MaxRetries
VARIABLES status, outbox, processed, retries, effects
vars == <<status, outbox, processed, retries, effects>>
Init ==
  /\ status = [t \in Transactions |-> "Pending"]
  /\ outbox = {} /\ processed = {}
  /\ retries = [t \in Transactions |-> 0]
  /\ effects = [t \in Transactions |-> 0]
Authorize(t) ==
  /\ status[t] = "Pending"
  /\ status' = [status EXCEPT ![t] = "Authorized"]
  /\ outbox' = outbox \cup {t}
  /\ UNCHANGED <<processed, retries, effects>>
Consume(t) ==
  /\ t \in outbox /\ t \notin processed
  /\ status' = [status EXCEPT ![t] = "Settled"]
  /\ processed' = processed \cup {t}
  /\ effects' = [effects EXCEPT ![t] = @ + 1]
  /\ UNCHANGED <<outbox, retries>>
Redeliver(t) ==
  /\ t \in outbox /\ t \in processed /\ retries[t] < MaxRetries
  /\ retries' = [retries EXCEPT ![t] = @ + 1]
  /\ UNCHANGED <<status, processed, effects, outbox>>
Done == /\ \A t \in Transactions : t \in processed
        /\ UNCHANGED vars
Next == Done \/ \E t \in Transactions : Authorize(t) \/ Consume(t) \/ Redeliver(t)
Spec == Init /\ [][Next]_vars
TypeOK ==
  /\ status \in [Transactions -> {"Pending", "Authorized", "Settled"}]
  /\ outbox \subseteq Transactions /\ processed \subseteq Transactions
  /\ retries \in [Transactions -> 0..MaxRetries]
  /\ effects \in [Transactions -> Nat]
SettledRequiresIdempotencyKey ==
  \A t \in Transactions : status[t] = "Settled" => t \in processed
AtMostOnce == \A t \in Transactions : effects[t] <= 1
====
