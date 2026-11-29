import Lean

inductive State where
  | empty | loading | ready | failed
  deriving DecidableEq, Repr, Lean.ToJson

inductive Command where
  | start | complete | fail | reset
  deriving DecidableEq, Repr, Lean.ToJson

inductive Error where
  | invalidTransition
  deriving DecidableEq, Repr, Lean.ToJson

/-- Transição total com erro explícito para comandos fora de sua precondição. -/
def step (s : State) (c : Command) : Except Error State :=
  match s, c with
  | .empty, .start => .ok .loading
  | .loading, .complete => .ok .ready
  | .loading, .fail => .ok .failed
  | .failed, .reset | .ready, .reset => .ok .empty
  | _, _ => .error .invalidTransition

theorem ready_only_from_loading (s : State) (c : Command) :
    step s c = .ok .ready ↔ s = .loading ∧ c = .complete := by
  cases s <;> cases c <;> simp [step]

theorem reset_from_terminal (s : State) :
    step s .reset = .ok .empty ↔ s = .ready ∨ s = .failed := by
  cases s <;> simp [step]

def main : IO Unit := do
  let mut rows : Array Lean.Json := #[]
  for s in [State.empty, .loading, .ready, .failed] do
    for c in [Command.start, .complete, .fail, .reset] do
      let (next, error) := match step s c with
        | .ok state => (Lean.toJson state, Lean.Json.null)
        | .error reason => (Lean.Json.null, Lean.toJson reason)
      rows := rows.push (Lean.Json.mkObj [
        ("state", Lean.toJson s), ("command", Lean.toJson c),
        ("next", next), ("error", error)])
  IO.println (Lean.Json.arr rows).compress
