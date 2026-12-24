# Getting Started

This walkthrough uses the ready-to-use generator to create a C# class for a type marked with an attribute. It uses a YAML configuration file and a Liquid template; no template code or generator implementation needs to be written in C#.

The [YAML trigger](generator-triggers/yaml-generator-trigger.md) is the recommended starting point because multiline templates are easier to write with less escaping.

> [!IMPORTANT]
> The project is not production ready. The locally available prerelease package did not load in one verification attempt; see [Development Status](development-status.md) before trying the package-based walkthrough.

## Prerequisites

- A .NET SDK and a C# project.
- Access to the `MavFiFoundation.SourceGenerators.MFFImplementations` NuGet package.

To try the example in a new project:

```shell
dotnet new console -n GeneratorExample
cd GeneratorExample
```

## 1. Add the generator

From the project directory, add the ready-to-use package. The `--prerelease` option includes prerelease versions:

```shell
dotnet add package MavFiFoundation.SourceGenerators.MFFImplementations --prerelease
```

This package supplies the generator, configuration analyzer, and code fix. See its [package page](packages/MavFiFoundation.SourceGenerators.MFFImplementations.md) for more information.

## 2. Add a type to find

Create `Widget.cs`:

```csharp
namespace Example;

public sealed class GenerateExampleAttribute : System.Attribute { }

[GenerateExample]
public class Widget { }
```

The attribute is a marker for this example. The attribute type's fully qualified name will be used in the configuration.

## 3. Configure generation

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

The attribute type locator finds types marked with `Example.GenerateExampleAttribute`. For each match, `srcOutputInfos` renders a file name and source using that type as `srcType`. For `Widget`, the templates produce `GeneratedWidget.g.cs` and a `GeneratedWidget` class. The example deliberately generates the class in the global namespace.

Add the file to the project as an additional file so the compiler passes it to the generator:

```xml
<ItemGroup>
  <AdditionalFiles Include="Example.CodeGen.yml" />
</ItemGroup>
```

Add this item group inside the `<Project>` element of the `.csproj` file. The `.CodeGen.yml` suffix identifies the file as YAML generator configuration.

## 4. Build and use the generated type

Replace `Program.cs` in the new console project with:

```csharp
System.Console.WriteLine(typeof(GeneratedWidget).FullName);
```

Build and run:

```shell
dotnet build
dotnet run --no-build
```

When generation succeeds, the output is `GeneratedWidget`. The generated source is equivalent to:

```csharp
public partial class GeneratedWidget
{
}
```

Generated source is added to the compilation in memory. To also write generated files to disk for inspection, add this property to the project and build again:

```xml
<PropertyGroup>
  <EmitCompilerGeneratedFiles>true</EmitCompilerGeneratedFiles>
</PropertyGroup>
```

With the default output paths, look under `obj/Debug/<target-framework>/generated/` for `GeneratedWidget.g.cs`.

## Troubleshooting

- If no source is generated, check the file suffix, the `AdditionalFiles` entry, and the attribute's fully qualified name.
- Check build output for generator or analyzer warnings, including `CS8032` and `CS8785`. A generator that cannot load or throws an exception may not produce source even if the build otherwise succeeds. Check that the package and its analyzer dependencies are available and compatible with the SDK.
- If the generated type cannot be found, confirm the template's namespace and the name produced by the file and source templates.

## Next steps

- Learn about the [generation pipeline](introduction.md) and available packages.
- Use the [configuration](configuration-reference.md) and [template](template-reference.md) references for available fields and metadata.
- Explore [generator triggers](generator-triggers/attribute-generator-trigger.md), [type locators](type-locators/attribute-type-locator.md), and [builders](builders/liquid-builder.md).
