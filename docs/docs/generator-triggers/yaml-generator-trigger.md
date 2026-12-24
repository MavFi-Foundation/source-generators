# MFFYamlGeneratorTrigger

`MFFYamlGeneratorTrigger` reads generator configuration from additional files whose names end in `.CodeGen.yml` or `.CodeGen.yaml`. The YAML describes an [MFFGeneratorInfoModel](../../api/MavFiFoundation.SourceGenerators.Models.MFFGeneratorInfoModel.yml).

YAML is the recommended trigger for most configurations: block scalars keep multiline templates readable and generally require less escaping than JSON or inline attribute configuration.

## Example

Using the marker attribute and `Widget` type from [Getting Started](../getting-started.md), create `Example.CodeGen.yml`:

```yaml
srcLocatorType: MFFAttributeTypeLocator
srcLocatorInfo: Example.GenerateExampleAttribute
srcOutputInfos:
  - fileNameBuilderInfo: 'Generated{{ srcType.Name }}.g.cs'
    sourceBuilderType: MFFLiquidBuilder
    sourceBuilderInfo: |-
      public partial class Generated{{ srcType.Name }}
      {
      }
```

Include the file in the consuming `.csproj`:

```xml
<ItemGroup>
  <AdditionalFiles Include="Example.CodeGen.yml" />
</ItemGroup>
```

When the generator loads successfully, `Widget` produces `GeneratedWidget.g.cs`. `srcOutputInfos` configures output per matched type; `genOutputInfos` configures output for the selected types together. See [builders](../builders/liquid-builder.md) for both forms.

The [JSON](json-generator-trigger.md) and [XML](xml-generator-trigger.md) triggers provide equivalent file-based entry points. See the [API reference](../../api/MavFiFoundation.SourceGenerators.GeneratorTriggers.MFFYamlGeneratorTrigger.yml) for details.
