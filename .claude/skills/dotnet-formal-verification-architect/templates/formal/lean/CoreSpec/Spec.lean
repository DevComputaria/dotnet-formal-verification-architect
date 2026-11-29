import Std
namespace Finance
inductive Status where
  | pending | authorized | settled | cancelled
  deriving DecidableEq, Repr
inductive Command where
  | authorize | settle | cancel
  deriving DecidableEq, Repr

structure Ledger where
  sourceId : Nat
  targetId : Nat
  source : Int
  target : Int
  deriving DecidableEq, Repr

inductive TransferError where
  | sameAccount | nonPositiveAmount | insufficientFunds
  deriving DecidableEq, Repr

def Absorbing (step : Status → Command → Status) (s : Status) : Prop :=
  ∀ cmd, step s cmd = s

def ConservesBalance (before after : Ledger) : Prop :=
  after.source + after.target = before.source + before.target

def SourceSolvent (after : Ledger) : Prop := 0 ≤ after.source
end Finance
