# MFFIncludedTypeLocator

`MFFIncludedTypeLocator` uses the type supplied by a generator trigger instead of searching for types. It is useful with the [attribute trigger](../generator-triggers/attribute-generator-trigger.md), which can pass the decorated type as locator information.

## Example

Set the locator name to `MFFIncludedTypeLocator` and omit `srcLocatorInfo` in `MFFGenerateSourceAttribute`:

```csharp
using MavFiFoundation.SourceGenerators;

[MFFGenerateSource(
    "MFFIncludedTypeLocator",
    srcOutputInfo: """
    [
      {
        "FileNameBuilderInfo": "Generated{{ srcType.Name }}.g.cs",
        "SourceBuilderType": "MFFScribanBuilder",
        "SourceBuilderInfo": "public partial class Generated{{ srcType.Name }} { }"
      }
    ]
    """)]
public class Widget
{
}
```

The attribute trigger supplies `Widget` to the locator. When generation succeeds, this configuration produces `GeneratedWidget.g.cs` containing `GeneratedWidget`. The raw string literal requires C# 11 or later; the project must also reference the [Shared package](../packages/MavFiFoundation.SourceGenerators.Shared.md) for the attribute.

The locator expects a type record supplied by the trigger, not a type-name string. A file-based trigger does not provide a decorated type; use the [attribute](attribute-type-locator.md) or [Dynamic LINQ](dynamic-linq-type-locator.md) locator to find types from file configuration.

See the [API reference](../../api/MavFiFoundation.SourceGenerators.TypeLocators.MFFIncludedTypeLocator.yml).
