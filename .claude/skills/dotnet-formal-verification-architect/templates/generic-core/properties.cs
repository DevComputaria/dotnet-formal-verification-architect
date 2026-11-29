using System.Text.Json;
using FsCheck.Xunit;
using Xunit;

namespace GenericCore;

public class CoreProperties
{
    private sealed record Row(bool state, bool observed, bool next);
    private static readonly Row[] Table = JsonSerializer.Deserialize<Row[]>(
        File.ReadAllText(Path.Combine(AppContext.BaseDirectory, "oracle.json")))!;

    private static bool Expected(bool state, bool observed) =>
        Table.Single(row => row.state == state && row.observed == observed).next;

    [Fact]
    public void EveryTransitionMatchesLean()
    {
        foreach (bool state in new[] { false, true })
            foreach (bool observed in new[] { false, true })
                Assert.Equal(Expected(state, observed), Core.Step(state, observed));
    }

    [Property]
    public bool SequencesMatchLean(bool initial, bool[] observations) =>
        observations.Aggregate(initial, Core.Step) == observations.Aggregate(initial, Expected);
}
