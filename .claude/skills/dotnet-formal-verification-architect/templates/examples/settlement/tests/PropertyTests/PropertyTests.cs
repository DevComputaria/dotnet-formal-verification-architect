using System.Numerics;
using System.Text.Json;
using FsCheck.Xunit;
using Settlement;
using Xunit;

public class PropertyTests
{
    private sealed record Row(string status, string command, string next);
    private static readonly Row[] Rows = JsonSerializer.Deserialize<Row[]>(
        File.ReadAllText(Path.Combine(AppContext.BaseDirectory, "transitions.json")))!;

    private static Status Expected(Status s, Command c) => Enum.Parse<Status>(
        Rows.Single(r => r.status == s.ToString() && r.command == c.ToString()).next);

    [Fact]
    public void EveryTransitionMatchesLean()
    {
        foreach (var s in Enum.GetValues<Status>())
            foreach (var c in Enum.GetValues<Command>())
                Assert.Equal(Expected(s, c), LedgerCore.Step(s, c));
    }

    [Property(MaxTest = 1000)]
    public bool CommandSequencesMatchLean(Status initial, Command[] commands) =>
        commands.Aggregate(initial, Expected) == commands.Aggregate(initial, LedgerCore.Step);

    [Property(MaxTest = 1000)]
    public bool FundedTransfersMoveExactlyTheRequestedAmount(uint rawAmount, uint remainder, long target)
    {
        BigInteger amount = (BigInteger)rawAmount + 1;
        var before = new Ledger(new(1, amount + remainder), new(2, target));
        var (after, error) = LedgerCore.Transfer(before, amount);
        return error is null && after.Source.Cents == remainder &&
            after.Target.Cents == target + amount &&
            before.Source.Cents + before.Target.Cents == after.Source.Cents + after.Target.Cents;
    }

    [Property]
    public bool RejectionsPreserveState(uint funds, bool sameAccount, int rawAmount)
    {
        var state = new Ledger(new(1, funds), new(sameAccount ? 1u : 2u, 0));
        var (after, error) = LedgerCore.Transfer(state, rawAmount);
        TransferError? expected = sameAccount ? TransferError.SameAccount :
            rawAmount <= 0 ? TransferError.NonPositiveAmount :
            rawAmount > (long)funds ? TransferError.InsufficientFunds : null;
        return error == expected && (error is null || after == state);
    }
}
