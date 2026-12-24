# Development Status

MavFiFoundation.SourceGenerators is in active development and is not production ready. APIs, configuration, package contents, and behavior may change. Treat the documentation and examples as a description of the current implementation rather than a stability guarantee.

## What has been checked

The following is a snapshot of local verification on December 24, 2026, not a supported-platform matrix:

| Environment | Result |
| --- | --- |
| Linux, .NET SDK 11.0.101, `net10.0` example project | The getting-started and component examples generated and compiled when using references to the current generator projects. The examples were built with shared compilation disabled. |
| Linux, .NET SDK 11.0.101, locally available `MFFImplementations` 1.0.0-pre-1 package | The package-based example failed to load its generator and analyzer (`CS8032`). The local package artifact was built from an older revision; this does not establish the behavior of any published package or a newly built package. |

These checks do not establish support for other SDKs, target frameworks, IDEs, or package builds. Verify the exact package and toolchain you intend to use.

## Known limitations

- **Grouped-only output:** In the current implementation, omitting `srcOutputInfos` when using `genOutputInfos` can cause generation to fail. Set `srcOutputInfos: []` for a grouped-only YAML configuration. See the [Scriban](builders/scriban-builder.md) and [Liquid](builders/liquid-builder.md) examples.
- **Analyzer loading:** The local prerelease package check above did not generate source. If a build reports `CS8032` or `CS8785`, inspect the warning rather than assuming generated code was produced. The package-based getting-started path has not been verified successfully with that artifact.
- **Smoke build:** A local `net10.0` smoke-project build with SDK 11.0.101 and shared compilation disabled failed with a generator `ArgumentNullException` for `SrcLocatorType` and subsequent missing `GeneratorConstants` errors. The isolated documentation examples passed; this does not establish that the smoke suite passes.
- **Resource loading:** The default trigger's resource-loading pass handles `srcLocatorInfo` and per-type `srcOutputInfos` source templates, not grouped source templates or file-name templates. See the [configuration reference](configuration-reference.md#external-resources).

For general usage, see [Getting Started](getting-started.md). For configuration and template details, see the [configuration reference](configuration-reference.md) and [template reference](template-reference.md).
