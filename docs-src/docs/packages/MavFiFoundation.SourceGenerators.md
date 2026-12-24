# MavFiFoundation.SourceGenerators

The core package provides the building blocks for configurable Roslyn incremental generators and analyzers. Choose it when creating or extending a generator; for a ready-to-use generator, choose [MFFImplementations](MavFiFoundation.SourceGenerators.MFFImplementations.md).

![Package selection: ready-to-use generation, extension components, and testing helpers](../../images/package-guide.svg)

```shell
dotnet add package MavFiFoundation.SourceGenerators
```

## Components

- **Generator triggers** read configuration from attributes or YAML, JSON, and XML additional files. See [generator triggers](../generator-triggers/toc.yml).
- **Type locators** select the source types passed to builders. See [type locators](../type-locators/toc.yml).
- **Builders** produce source and file names using Scriban or Liquid templates. See [builders](../builders/toc.yml).
- **Resource loaders and plugin providers** supply resources and register the components used by a generator.

`MFFGeneratorBase` and `MFFGeneratorPluginsProvider` provide starting points for concrete implementations. The companion [CodeFixes](MavFiFoundation.SourceGenerators.CodeFixes.md) package supplies a base for configuration code fixes; [Shared](MavFiFoundation.SourceGenerators.Shared.md) contains common models and attributes.

See the [API reference](../../api/MavFiFoundation.SourceGenerators.yml) for the public types.
