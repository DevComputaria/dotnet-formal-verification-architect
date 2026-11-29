using Microsoft.Coyote;
using Microsoft.Coyote.Specifications;
using Microsoft.Coyote.SystematicTesting;
using Settlement;
using Xunit;

public class ConcurrencyTests
{
    [Fact]
    public void DuplicateDeliverySettlesOncePerKey()
    {
        var config = Configuration.Create().WithTestingIterations(500).WithMaxSchedulingSteps(100);
        var engine = TestingEngine.Create(config, async () =>
        {
            var coordinator = new SettlementCoordinator();
            var results = await Task.WhenAll(coordinator.TrySettleAsync("a"),
                coordinator.TrySettleAsync("a"), coordinator.TrySettleAsync("b"));
            Specification.Assert(results[0] != results[1] && results[2], "Cada chave deve vencer uma vez.");
            Specification.Assert(coordinator.SettledCount == 2, "Total incorreto.");
        });
        engine.Run();
        Assert.True(engine.TestReport.NumOfFoundBugs == 0, engine.TestReport.GetText(config));
    }
}
