# MFFLiquidBuilder

`MFFLiquidBuilder` renders generated source or file names using [Liquid syntax](https://shopify.github.io/liquid/), implemented by [Scriban's Liquid support](https://github.com/scriban/scriban/blob/master/doc/liquid-support.md). It is registered by the ready-to-use generator.

## Generate a file per type

The following YAML configuration uses the marker attribute from [Getting Started](../getting-started.md). Add the file as an `AdditionalFiles` item in the project.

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

For a matched `Widget` type, this produces `GeneratedWidget.g.cs` containing `GeneratedWidget`. Each `srcOutputInfos` entry is rendered once per selected type.

## Generate one file for the selected types

Use `genOutputInfos` instead when one output should use the entire collection:

```yaml
srcLocatorType: MFFAttributeTypeLocator
srcLocatorInfo: Example.GenerateExampleAttribute
srcOutputInfos: []
genOutputInfos:
  - fileNameBuilderInfo: 'GeneratedNames.g.cs'
    sourceBuilderType: MFFLiquidBuilder
    sourceBuilderInfo: |-
      public static class GeneratedNames
      {
      {% for type in srcTypes %}
          public const string {{ type.Name }} = "{{ type.Name }}";
      {% endfor %}
      }
```

Each `genOutputInfos` entry is rendered once with the selected collection, including when it is empty. Specify an empty `srcOutputInfos` list for a grouped-only configuration; omitting it can cause generation to fail in the current implementation.

## Template context

| Output | Available variables |
| --- | --- |
| `srcOutputInfos` | `srcType`, `outputInfos` |
| `genOutputInfos` | `srcTypes`, `outputInfos` |

`srcType` is an [MFFTypeSymbolRecord](../../api/MavFiFoundation.SourceGenerators.Models.MFFTypeSymbolRecord.yml); `srcTypes` is a collection of those records. `outputInfos` contains the entry's additional output information. The same context is available when rendering the file name.

`sourceBuilderType` selects the source template language. `fileNameBuilderType` can independently select the file-name builder; when omitted, the ready-to-use generator defaults to Scriban. Specify `fileNameBuilderType: MFFLiquidBuilder` when the file-name template needs Liquid syntax, and give generated files unique names to avoid collisions.

See the [builder API](../../api/MavFiFoundation.SourceGenerators.Builders.MFFLiquidBuilder.yml) and [Scriban builder](scriban-builder.md).
