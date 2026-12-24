# MFFJsonGeneratorTrigger

`MFFJsonGeneratorTrigger` reads generator configuration from additional files whose names end in `.CodeGen.json`. The JSON describes an [MFFGeneratorInfoModel](../../api/MavFiFoundation.SourceGenerators.Models.MFFGeneratorInfoModel.yml).

## Example

Using the marker attribute and `Widget` type from [Getting Started](../getting-started.md), create `Example.CodeGen.json`:

```json
{
  "srcLocatorType": "MFFAttributeTypeLocator",
  "srcLocatorInfo": "Example.GenerateExampleAttribute",
  "srcOutputInfos": [
    {
      "fileNameBuilderInfo": "Generated{{ srcType.Name }}.g.cs",
      "sourceBuilderType": "MFFScribanBuilder",
      "sourceBuilderInfo": "public partial class Generated{{ srcType.Name }}\n{\n}"
    }
  ]
}
```

Include the file in the consuming `.csproj`:

```xml
<ItemGroup>
  <AdditionalFiles Include="Example.CodeGen.json" />
</ItemGroup>
```

When the generator loads successfully, `Widget` produces `GeneratedWidget.g.cs`. `srcOutputInfos` configures output per matched type; `genOutputInfos` configures output for the selected types together. See [builders](../builders/scriban-builder.md) for both forms.

The [YAML](yaml-generator-trigger.md) and [XML](xml-generator-trigger.md) triggers provide equivalent file-based entry points. See the [API reference](../../api/MavFiFoundation.SourceGenerators.GeneratorTriggers.MFFJsonGeneratorTrigger.yml) for details.
