namespace GenericCore;

[AttributeUsage(AttributeTargets.Class | AttributeTargets.Struct)]
public sealed class FormalCoreAttribute : Attribute { }

public enum State { Empty, Loading, Ready, Failed }
public enum Command { Start, Complete, Fail, Reset }
public enum Error { InvalidTransition }

[FormalCore]
public static class Core
{
    public static (State? Next, Error? Error) Step(State state, Command command) =>
        (state, command) switch
        {
            (State.Empty, Command.Start) => (State.Loading, null),
            (State.Loading, Command.Complete) => (State.Ready, null),
            (State.Loading, Command.Fail) => (State.Failed, null),
            (State.Ready or State.Failed, Command.Reset) => (State.Empty, null),
            _ => (null, Error.InvalidTransition)
        };
}
