namespace GenericCore;

[AttributeUsage(AttributeTargets.Class | AttributeTargets.Struct)]
public sealed class FormalCoreAttribute : Attribute { }

[FormalCore]
public static class Core
{
    public static bool Step(bool state, bool observed) => state || observed;
}
