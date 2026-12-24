# MavFiFoundation.SourceGenerators.Extras

This package provides additional generated helpers for projects, tests, and tools that use the MavFi Foundation generator ecosystem.

```shell
dotnet add package MavFiFoundation.SourceGenerators.Extras
```

The project uses the concrete generator when it builds, including to generate constants through `MFFCreateGeneratorConstantsAttribute`. Unlike [Shared](MavFiFoundation.SourceGenerators.Shared.md), it depends on a concrete generator implementation for its build.

For the ready-to-use generator itself, see [MFFImplementations](MavFiFoundation.SourceGenerators.MFFImplementations.md).
