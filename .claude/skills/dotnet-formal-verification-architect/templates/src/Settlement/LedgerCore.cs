using System.Numerics;

namespace Settlement;

[AttributeUsage(AttributeTargets.Class | AttributeTargets.Struct)]
public sealed class FormalCoreAttribute : Attribute { }

public enum Status { Pending, Authorized, Settled, Cancelled }
public enum Command { Authorize, Settle, Cancel }
public enum TransferError { SameAccount, NonPositiveAmount, InsufficientFunds }
public readonly record struct Account(uint Id, BigInteger Cents);
public readonly record struct Ledger(Account Source, Account Target);

[FormalCore]
public static class LedgerCore
{
    public static Status Step(Status status, Command command) => (status, command) switch
    {
        (Status.Pending, Command.Authorize) => Status.Authorized,
        (Status.Authorized, Command.Settle) => Status.Settled,
        (Status.Pending or Status.Authorized, Command.Cancel) => Status.Cancelled,
        _ => status
    };

    public static (Ledger State, TransferError? Error) Transfer(Ledger state, BigInteger amount)
    {
        if (state.Source.Id == state.Target.Id)
            return (state, TransferError.SameAccount);
        if (amount <= 0)
            return (state, TransferError.NonPositiveAmount);
        if (state.Source.Cents < amount)
            return (state, TransferError.InsufficientFunds);

        return (new Ledger(state.Source with { Cents = state.Source.Cents - amount },
                           state.Target with { Cents = state.Target.Cents + amount }), null);
    }
}
