# MavFiFoundation.SourceGenerators.Testing.XUnit

This package adds xUnit-specific test data and serialization helpers to [Testing](MavFiFoundation.SourceGenerators.Testing.md).

```shell
dotnet add package MavFiFoundation.SourceGenerators.Testing.XUnit
```

`MFFGeneratorXUnitTestData`, `MFFAnalyzerXUnitTestData`, and `MFFCodeFixXUnitTestData` support xUnit serialization of their respective test scenarios. Use them with the framework-independent test helpers when passing scenarios to xUnit tests.
