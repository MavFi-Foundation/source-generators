# MFFXmlGeneratorTrigger

`MFFXmlGeneratorTrigger` reads generator configuration from additional files whose names end in `.CodeGen.xml`. The XML describes an [MFFGeneratorInfoModel](../../api/MavFiFoundation.SourceGenerators.Models.MFFGeneratorInfoModel.yml).

## Example

Using the marker attribute and `Widget` type from [Getting Started](../getting-started.md), create `Example.CodeGen.xml`:

```xml
<MFFGeneratorInfoModel>
  <SrcLocatorType>MFFAttributeTypeLocator</SrcLocatorType>
  <SrcLocatorInfo type="System.String">Example.GenerateExampleAttribute</SrcLocatorInfo>
  <SrcOutputInfos>
    <MFFBuilderModel>
      <FileNameBuilderInfo>Generated{{ srcType.Name }}.g.cs</FileNameBuilderInfo>
      <SourceBuilderType>MFFScribanBuilder</SourceBuilderType>
      <SourceBuilderInfo type="System.String">public partial class Generated{{ srcType.Name }}
{
}</SourceBuilderInfo>
    </MFFBuilderModel>
  </SrcOutputInfos>
</MFFGeneratorInfoModel>
```

Include the file in the consuming `.csproj`:

```xml
<ItemGroup>
  <AdditionalFiles Include="Example.CodeGen.xml" />
</ItemGroup>
```

When the generator loads successfully, `Widget` produces `GeneratedWidget.g.cs`. `SrcOutputInfos` configures output per matched type; `GenOutputInfos` configures output for the selected types together. XML element names use the model's property names. See [builders](../builders/scriban-builder.md) for both output forms.

The [YAML](yaml-generator-trigger.md) and [JSON](json-generator-trigger.md) triggers provide equivalent file-based entry points. See the [API reference](../../api/MavFiFoundation.SourceGenerators.GeneratorTriggers.MFFXmlGeneratorTrigger.yml) for details.
