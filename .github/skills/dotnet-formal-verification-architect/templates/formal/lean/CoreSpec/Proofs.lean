import CoreSpec.Model
namespace Finance
theorem settled_absorbing : Absorbing step .settled := by
  intro cmd
  cases cmd <;> rfl

theorem cancelled_absorbing : Absorbing step .cancelled := by
  intro cmd
  cases cmd <;> rfl

theorem transfer_safe (s next : Ledger) (amount : Int)
    (h : transfer s amount = .ok next) :
    ConservesBalance s next ∧ SourceSolvent next := by
  unfold transfer at h
  split at h
  · contradiction
  split at h
  · contradiction
  split at h
  · contradiction
  cases h
  constructor <;> dsimp [ConservesBalance, SourceSolvent] <;> omega
end Finance
