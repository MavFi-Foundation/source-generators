# MavFiFoundation.SourceGenerators.CodeFixes

This package provides core functionality for code fixes that address source generator configuration diagnostics. It is intended for authors of custom generator tooling.

```shell
dotnet add package MavFiFoundation.SourceGenerators.CodeFixes
```

## Where it fits

`MFFGeneratorCodeFixBase` provides a base for a concrete code fix implementation. Pair it with the generator and analyzer components in [SourceGenerators](MavFiFoundation.SourceGenerators.md). To use the existing generator and code fix without creating your own implementation, install [MFFImplementations](MavFiFoundation.SourceGenerators.MFFImplementations.md).

Use the [Testing](MavFiFoundation.SourceGenerators.Testing.md) package to help verify analyzer diagnostics and code fixes.
