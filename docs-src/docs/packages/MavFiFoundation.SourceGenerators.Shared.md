# MavFiFoundation.SourceGenerators.Shared

The shared package contains types used by the generator ecosystem, including attributes, configuration and source-type models, serializers, and utilities.

```shell
dotnet add package MavFiFoundation.SourceGenerators.Shared
```

## Contents

- Attributes such as `MFFGenerateSourceAttribute` describe generation or resources in source code.
- Models such as `MFFGeneratorInfoModel` and `MFFBuilderModel` describe generation configuration.
- JSON, XML, and YAML serializers read and write supported configuration formats.
- Shared records and utilities represent source types and other generator data.

Use the package where these types are needed by a target project, generator, test, or tool. See [generator triggers](../generator-triggers/toc.yml) and the [API reference](../../api/MavFiFoundation.SourceGenerators.yml) for more information.
