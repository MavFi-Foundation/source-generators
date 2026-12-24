# Introduction

MavFiFoundation.SourceGenerators is an extensible, template-based source generation framework built on [Roslyn incremental generators](https://github.com/dotnet/roslyn/blob/main/docs/features/incremental-generators.md). It uses information about types in a C# project to generate additional C# source during compilation.

> [!IMPORTANT]
> This project is in development and is not production ready. See [Development Status](development-status.md) for verified environments and known limitations.

The ready-to-use implementation includes a generator, a configuration analyzer, and a code fix. It supports attribute and file-based configuration, several ways to select types, and Scriban and Liquid templates. Generator authors can also use the underlying components to build their own implementation.

## How generation works

![Generation pipeline: a trigger provides configuration, a type locator selects types, and a builder renders generated C# source.](../images/generator-pipeline.svg)

1. A **generator trigger** supplies configuration from an attribute or a file.
2. A **type locator** selects the source types to use.
3. A **builder** renders source and file names using a template.
4. The resulting source is added to the compilation.

Configuration can describe output for each selected type (`srcOutputInfos`) or output for the selected types as a group (`genOutputInfos`). See [Getting Started](getting-started.md) for a complete per-type example.

## Generator triggers

Triggers determine where configuration comes from:

The [YAML trigger](generator-triggers/yaml-generator-trigger.md) is the recommended starting point: YAML block scalars make multiline templates easier to read and generally require less escaping than JSON or inline attribute configuration. Choose another trigger when it better fits your project.

- [Attribute trigger](generator-triggers/attribute-generator-trigger.md): configure generation on a type.
- [YAML trigger](generator-triggers/yaml-generator-trigger.md): use a `.CodeGen.yml` or `.CodeGen.yaml` file.
- [JSON trigger](generator-triggers/json-generator-trigger.md): use a `.CodeGen.json` file.
- [XML trigger](generator-triggers/xml-generator-trigger.md): use a `.CodeGen.xml` file.

File-based configuration must be supplied to the compiler as an additional file.

## Type locators

Type locators choose which types are passed to builders:

- [Attribute type locator](type-locators/attribute-type-locator.md): select types by attribute.
- [Dynamic LINQ type locator](type-locators/dynamic-linq-type-locator.md): select types using a [Dynamic LINQ](https://dynamic-linq.net/overview) query.
- [Included type locator](type-locators/included-type-locator.md): use the type supplied by the trigger.

## Builders

Builders render source and file names from templates. The built-in options are the [Scriban builder](builders/scriban-builder.md) and the [Liquid builder](builders/liquid-builder.md).

## Choose a package

Start with [MFFImplementations](packages/MavFiFoundation.SourceGenerators.MFFImplementations.md) for the ready-to-use generator. Use [SourceGenerators](packages/MavFiFoundation.SourceGenerators.md) and [CodeFixes](packages/MavFiFoundation.SourceGenerators.CodeFixes.md) to create or extend implementations; [Shared](packages/MavFiFoundation.SourceGenerators.Shared.md) provides common attributes and models. The [Testing](packages/MavFiFoundation.SourceGenerators.Testing.md) and [Testing.XUnit](packages/MavFiFoundation.SourceGenerators.Testing.XUnit.md) packages provide test helpers.

Continue with [Getting Started](getting-started.md), the [configuration](configuration-reference.md) and [template](template-reference.md) references, or the [API reference](../api/MavFiFoundation.SourceGenerators.yml).
