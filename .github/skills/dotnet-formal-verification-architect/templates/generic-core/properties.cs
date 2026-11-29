using System.Text.Json;
using System.Text.Json.Serialization;
using FsCheck.Xunit;
using Xunit;

namespace GenericCore;

public class CoreProperties
{
    private sealed record Row(State State, Command Command, State? Next, Error? Error);

    private static readonly Dictionary<(State, Command), Row> Table = LoadOracle();

    private static Dictionary<(State, Command), Row> LoadOracle()
    {
        var options = new JsonSerializerOptions { PropertyNamingPolicy = JsonNamingPolicy.CamelCase };
        options.Converters.Add(new JsonStringEnumConverter(JsonNamingPolicy.CamelCase, allowIntegerValues: false));
        var json = File.ReadAllText(Path.Combine(AppContext.BaseDirectory, "oracle.json"));
        var rows = JsonSerializer.Deserialize<Row[]>(json, options)!;
        return rows.ToDictionary(row => (row.State, row.Command));
    }

    [Fact]
    public void EveryTransitionMatchesLean()
    {
        var states = Enum.GetValues<State>();
        var commands = Enum.GetValues<Command>();
        Assert.Equal(states.Length * commands.Length, Table.Count);
        foreach (var state in states)
        foreach (var command in commands)
        {
            var expected = Table[(state, command)];
            Assert.True(expected.Next.HasValue ^ expected.Error.HasValue);
            Assert.Equal((expected.Next, expected.Error), Core.Step(state, command));
        }
    }

    [Property]
    public bool SequencesRespectLean(State initial, Command[] commands)
    {
        var state = initial;
        foreach (var command in commands)
        {
            var expected = Table[(state, command)];
            if (Core.Step(state, command) != (expected.Next, expected.Error))
                return false;
            if (expected.Next is not State next)
                break;
            state = next;
        }
        return true;
    }
}
