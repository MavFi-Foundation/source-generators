# MFFDynamicLinqTypeLocator

`MFFDynamicLinqTypeLocator` selects types using a [Dynamic LINQ](https://dynamic-linq.net/overview) predicate over [MFFTypeSymbolRecord](../../api/MavFiFoundation.SourceGenerators.Models.MFFTypeSymbolRecord.yml) values. Set `srcLocatorType` to the locator name and `srcLocatorInfo` to the predicate.

## Example

With the `Widget` type from [Getting Started](../getting-started.md), this YAML configuration selects types named `Widget`:

```yaml
srcLocatorType: MFFDynamicLinqTypeLocator
srcLocatorInfo: 'Name == "Widget"'
srcOutputInfos:
  - fileNameBuilderInfo: 'Generated{{ srcType.Name }}.g.cs'
    sourceBuilderType: MFFLiquidBuilder
    sourceBuilderInfo: 'public partial class Generated{{ srcType.Name }} { }'
```

Use a `.CodeGen.yml` file and include it as an additional file as shown in [Getting Started](../getting-started.md). `Name` is the simple type name; use properties such as `ContainingNamespace` or `FullyQualifiedName` to narrow the selection further.

## Search options

By default, the locator searches types in the project being compiled. To specify options, supply a **JSON string** representing [MFFDynamicLinqTypeLocatorInfo](../../api/MavFiFoundation.SourceGenerators.Models.MFFDynamicLinqTypeLocatorInfo.yml) as `srcLocatorInfo`, even in a YAML trigger:

```yaml
srcLocatorInfo: '{"LinqWhere":"Name == \"Widget\"","Types2Exclude":["Example.HiddenWidget"]}'
```

`Assemblies2Search` lists referenced assembly names to include, `Types2Exclude` lists fully qualified type names to omit, and `NoSearchProjectTypes` excludes the compiling project's types when set to `true`. The predicate is parsed and evaluated by Dynamic LINQ.

See the [API reference](../../api/MavFiFoundation.SourceGenerators.TypeLocators.MFFDynamicLinqTypeLocator.yml).
