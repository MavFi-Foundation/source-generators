# MavFiFoundation.SourceGenerators

Build C# source from your project's types using configurable, template-based [Roslyn incremental generators](https://github.com/dotnet/roslyn/blob/main/docs/features/incremental-generators.md). Use the ready-to-use generator or extend the underlying components to build your own.

> This project is in development and is not production ready. See [Development Status](docs/docs/development-status.md) for known limitations.

## How it works

![Generation pipeline: a trigger provides configuration, a type locator selects types, and a builder renders generated C# source.](docs/images/generator-pipeline.svg)

- **Triggers** supply configuration through an attribute or a YAML, JSON, or XML file.
- **Type locators** select types, including by attribute or Dynamic LINQ query.
- **Builders** render source and file names using [Scriban](https://github.com/scriban/scriban/blob/master/doc/language.md) or [Liquid](https://github.com/scriban/scriban/blob/master/doc/liquid-support.md) templates.
- **Extensible components** let generator authors customize the generation pipeline. A configuration analyzer and code fix are included with the ready-to-use implementation.

The [YAML trigger](docs/docs/generator-triggers/yaml-generator-trigger.md) is recommended for most configurations: multiline templates are easier to read and generally require less escaping.

## Quick start

Install the ready-to-use generator in the C# project that will consume the generated code. The `--prerelease` option includes prerelease versions:

```shell
dotnet add package MavFiFoundation.SourceGenerators.MFFImplementations --prerelease
```

In the project file, include the configuration file as a compiler additional file:

```xml
<ItemGroup>
  <AdditionalFiles Include="Example.CodeGen.yml" />
</ItemGroup>
```

Add a marker attribute and apply it to a type:

```csharp
namespace Example;

public sealed class GenerateExampleAttribute : System.Attribute { }

[GenerateExample]
public class Widget { }
```

Create `Example.CodeGen.yml` in the project directory:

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

Build the project. The generator selects `Widget` and produces `GeneratedWidget.g.cs`:

```csharp
public partial class GeneratedWidget
{
}
```

This example uses a YAML file and a Liquid template; see the [package guide](docs/docs/packages/MavFiFoundation.SourceGenerators.MFFImplementations.md) for other options.

## Packages

| Package | Purpose |
| --- | --- |
| [MFFImplementations](docs/docs/packages/MavFiFoundation.SourceGenerators.MFFImplementations.md) | Ready-to-use generator, analyzer, and code fix |
| [SourceGenerators](docs/docs/packages/MavFiFoundation.SourceGenerators.md) | Core generator and plugin components |
| [CodeFixes](docs/docs/packages/MavFiFoundation.SourceGenerators.CodeFixes.md) | Components for custom configuration code fixes |
| [Shared](docs/docs/packages/MavFiFoundation.SourceGenerators.Shared.md) | Common attributes, models, and serializers |
| [Extras](docs/docs/packages/MavFiFoundation.SourceGenerators.Extras.md) | Additional generated helpers |
| [Testing](docs/docs/packages/MavFiFoundation.SourceGenerators.Testing.md) | Generator, analyzer, and code-fix test helpers |
| [Testing.XUnit](docs/docs/packages/MavFiFoundation.SourceGenerators.Testing.XUnit.md) | xUnit-specific test data and serialization |

All package names above use the `MavFiFoundation.SourceGenerators` prefix.

## Learn more

- [Introduction](docs/docs/introduction.md)
- [Getting Started](docs/docs/getting-started.md)
- [Configuration](docs/docs/configuration-reference.md) and [template](docs/docs/template-reference.md) references
- [Generator triggers](docs/docs/generator-triggers/toc.yml), [type locators](docs/docs/type-locators/toc.yml), and [builders](docs/docs/builders/toc.yml)
- [API reference](https://mavfi-foundation.github.io/source-generators/api/MavFiFoundation.SourceGenerators.html)

To build and preview the documentation locally, install the .NET 11 SDK and
[DocFX](https://dotnet.github.io/docfx/), then run `./docs/build-serv-docs.sh`.
The generated site is written to `_site/` and is not checked in.

## License

[GNU Lesser General Public License v3.0 or later](LICENSE).
