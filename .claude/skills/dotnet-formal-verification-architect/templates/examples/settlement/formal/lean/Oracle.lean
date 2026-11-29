import CoreSpec.Model
import Lean
open Finance Lean

def statusName : Status → String
  | .pending => "Pending"
  | .authorized => "Authorized"
  | .settled => "Settled"
  | .cancelled => "Cancelled"

def commandName : Finance.Command → String
  | .authorize => "Authorize"
  | .settle => "Settle"
  | .cancel => "Cancel"

def main : IO Unit := do
  let mut rows : Array Json := #[]
  for s in [Status.pending, .authorized, .settled, .cancelled] do
    for c in [Command.authorize, .settle, .cancel] do
      rows := rows.push (Json.mkObj [("status", toJson (statusName s)),
        ("command", toJson (commandName c)), ("next", toJson (statusName (step s c)))])
  IO.println (Json.arr rows).compress
