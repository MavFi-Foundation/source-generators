# MavFiFoundation.SourceGenerators.MFFImplementations

A ready-to-use Roslyn incremental source generator, configuration analyzer, and code fix. The generator supports attribute, YAML, JSON, and XML triggers with Scriban or Liquid templates.

```shell
dotnet add package MavFiFoundation.SourceGenerators.MFFImplementations
```

For file-based triggers, include the configuration files as compiler additional files in your project:

```xml
<ItemGroup>
  <AdditionalFiles Include="**/*.CodeGen.yml" />
</ItemGroup>
```

See the [package documentation](https://github.com/MavFi-Foundation/source-generators/blob/main/docs-src/docs/packages/MavFiFoundation.SourceGenerators.MFFImplementations.md) for an example and links to the available components.
