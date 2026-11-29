import Lean

/-- Acumula uma observação booleana no estado. -/
def step (state observed : Bool) : Bool := state || observed

theorem monotone (state observed : Bool) (h : state = true) :
    step state observed = true := by simp [step, h]

theorem idempotent (state observed : Bool) :
    step (step state observed) observed = step state observed := by
  cases state <;> cases observed <;> rfl

def main : IO Unit := do
  let mut rows : Array Lean.Json := #[]
  for state in [false, true] do
    for observed in [false, true] do
      rows := rows.push (Lean.Json.mkObj [("state", Lean.toJson state),
        ("observed", Lean.toJson observed), ("next", Lean.toJson (step state observed))])
  IO.println (Lean.Json.arr rows).compress
