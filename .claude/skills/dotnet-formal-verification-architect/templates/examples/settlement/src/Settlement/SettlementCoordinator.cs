using System.Collections.Concurrent;

namespace Settlement;

public sealed class SettlementCoordinator
{
    private readonly ConcurrentDictionary<string, byte> processed = new();
    private int settledCount;
    public int SettledCount => Volatile.Read(ref settledCount);

    public async Task<bool> TrySettleAsync(string key)
    {
        await Task.Yield();
        if (!processed.TryAdd(key, 0))
            return false;
        Interlocked.Increment(ref settledCount);
        return true;
    }
}
