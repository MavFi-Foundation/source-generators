# MavFiFoundation.SourceGenerators.Testing

Framework-independent helpers for testing Roslyn source generators, analyzers, and code fixes.

```shell
dotnet add package MavFiFoundation.SourceGenerators.Testing
```

## Contents

- Generator, analyzer, and code-fix verifier and assistant types support test execution.
- Test-data and provider types describe scenarios, source files, additional files, and expected results.
- Model builders help construct generator data for tests.

For xUnit-serializable test data, add [Testing.XUnit](MavFiFoundation.SourceGenerators.Testing.XUnit.md). Use these helpers in a test project alongside the generator or analyzer being tested.
