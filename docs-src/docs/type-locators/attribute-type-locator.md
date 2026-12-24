# MFFAttributeTypeLocator

`MFFAttributeTypeLocator` selects types that have a specified attribute. Set `srcLocatorType` to the locator name and `srcLocatorInfo` to the attribute's fully qualified name, including the `Attribute` suffix.

## Example

With the `Example.GenerateExampleAttribute` and `Widget` type from [Getting Started](../getting-started.md), this YAML configuration selects `Widget`:

```yaml
srcLocatorType: MFFAttributeTypeLocator
srcLocatorInfo: Example.GenerateExampleAttribute
srcOutputInfos:
  - fileNameBuilderInfo: 'Generated{{ srcType.Name }}.g.cs'
    sourceBuilderType: MFFLiquidBuilder
    sourceBuilderInfo: 'public partial class Generated{{ srcType.Name }} { }'
```

This is a complete file-based configuration; use a `.CodeGen.yml` file and include it as an additional file as shown in [Getting Started](../getting-started.md). Matching compares the configured name with the attribute name recorded for each type.

## Search options

By default, the locator searches types in the project being compiled. To specify search options, supply a **JSON string** representing [MFFAttributeTypeLocatorInfo](../../api/MavFiFoundation.SourceGenerators.Models.MFFAttributeTypeLocatorInfo.yml) as `srcLocatorInfo`, even in a YAML trigger:

```yaml
srcLocatorInfo: '{"Attribute2Find":"Example.GenerateExampleAttribute","Types2Exclude":["Example.HiddenWidget"]}'
```

`Assemblies2Search` lists referenced assembly names to include, `Types2Exclude` lists fully qualified type names to omit, and `NoSearchProjectTypes` excludes the compiling project's types when set to `true`. These options also apply to the [Dynamic LINQ locator](dynamic-linq-type-locator.md).

See the [API reference](../../api/MavFiFoundation.SourceGenerators.TypeLocators.MFFAttributeTypeLocator.yml).
