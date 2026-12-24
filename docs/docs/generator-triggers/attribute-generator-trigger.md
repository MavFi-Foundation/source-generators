# MFFAttributeGeneratorTrigger

`MFFAttributeGeneratorTrigger` reads generator configuration from an attribute on a type in the project being compiled. The ready-to-use generator recognizes [MFFGenerateSourceAttribute](../../api/MavFiFoundation.SourceGenerators.MFFGenerateSourceAttribute.yml) by default.

To use the attribute in project source, reference [MavFiFoundation.SourceGenerators.Shared](../packages/MavFiFoundation.SourceGenerators.Shared.md), as well as a generator implementation such as [MFFImplementations](../packages/MavFiFoundation.SourceGenerators.MFFImplementations.md).

## Example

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

The [included type locator](../type-locators/included-type-locator.md) uses the decorated `Widget` type. When generation succeeds, the example produces `GeneratedWidget.g.cs` containing a `GeneratedWidget` class in the global namespace. The raw string literal requires C# 11 or later.

## Configuration

The constructor accepts a locator name (`srcLocatorType`), optional locator information (`srcLocatorInfo`), and optional JSON arrays of builder configurations for `srcOutputInfo` and `genOutputInfo`. The former renders once per selected type; the latter renders once for the selected collection. The ready-to-use provider uses JSON to deserialize these arrays.

If locator information is omitted or `useSymbolForLocatorInfo` is `true`, the trigger passes the decorated type as locator information. This is the intended input for `MFFIncludedTypeLocator`. For a locator that selects other types, supply the appropriate locator information instead.

See the [API reference](../../api/MavFiFoundation.SourceGenerators.GeneratorTriggers.MFFAttributeGeneratorTrigger.yml) and [builders](../builders/scriban-builder.md) for further details.
