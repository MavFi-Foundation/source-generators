# MavFiFoundation.SourceGenerators.MFFImplementations

This package bundles the ready-to-use MavFi Foundation source generator, configuration analyzer, and code fix. Its default plugins support attribute, YAML, JSON, and XML triggers; included, attribute, and Dynamic LINQ type locators; and Scriban and Liquid builders.

![Package selection: ready-to-use generation, extension components, and testing helpers](../../images/package-guide.svg)

```shell
dotnet add package MavFiFoundation.SourceGenerators.MFFImplementations
```

The `MFFSourceGenerator` and `MFFCodeFix` projects supply the concrete implementations; they are not separate NuGet packages.

## File-based example

Add a configuration file as a compiler additional file in the consuming project:

```xml
<ItemGroup>
  <AdditionalFiles Include="Example.CodeGen.yml" />
</ItemGroup>
```

Define an attribute and apply it to a class:

```csharp
namespace Example;

public sealed class GenerateExampleAttribute : System.Attribute { }

[GenerateExample]
public class Widget { }
```

Create `Example.CodeGen.yml`:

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

Building the project generates `GeneratedWidget.g.cs` containing a `GeneratedWidget` class. For other file formats and attribute-based configuration, see [generator triggers](../generator-triggers/toc.yml); see [type locators](../type-locators/toc.yml) and [builders](../builders/toc.yml) for selection and template options.
