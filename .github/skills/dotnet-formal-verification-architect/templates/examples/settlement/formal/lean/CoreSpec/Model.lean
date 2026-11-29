import CoreSpec.Spec
namespace Finance
def step : Status → Command → Status
  | .pending, .authorize => .authorized
  | .authorized, .settle => .settled
  | .pending, .cancel | .authorized, .cancel => .cancelled
  | s, _ => s

def transfer (s : Ledger) (amount : Int) : Except TransferError Ledger :=
  if s.sourceId = s.targetId then .error .sameAccount
  else if amount ≤ 0 then .error .nonPositiveAmount
  else if s.source < amount then .error .insufficientFunds
  else .ok { s with source := s.source - amount, target := s.target + amount }
end Finance
