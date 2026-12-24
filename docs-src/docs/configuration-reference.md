# Configuration Reference

This page describes the ready-to-use generator's current configuration. [Getting Started](getting-started.md) provides a complete example, and the [development status](development-status.md) describes known limitations.

## Where configuration comes from

The [YAML trigger](generator-triggers/yaml-generator-trigger.md) is recommended for most configurations because block scalars make multiline templates easier to read and generally require less escaping. Other triggers remain available when they better fit your project.

| Trigger | Configuration |
| --- | --- |
| [YAML](generator-triggers/yaml-generator-trigger.md) | An additional file ending in `.CodeGen.yml` or `.CodeGen.yaml`. |
| [JSON](generator-triggers/json-generator-trigger.md) | An additional file ending in `.CodeGen.json`. |
| [XML](generator-triggers/xml-generator-trigger.md) | An additional file ending in `.CodeGen.xml`. |
| [Attribute](generator-triggers/attribute-generator-trigger.md) | An `MFFGenerateSourceAttribute` on a type in the compiling project. |

File triggers deserialize an [MFFGeneratorInfoModel](../api/MavFiFoundation.SourceGenerators.Models.MFFGeneratorInfoModel.yml). The following tables use YAML's camel-case names; JSON accepts these names, while XML uses Pascal-case model property names such as `SrcLocatorType`.

## Generator configuration

| Field | Meaning |
| --- | --- |
| `srcLocatorType` | Required name of the type locator. Built-in names are `MFFAttributeTypeLocator`, `MFFDynamicLinqTypeLocator`, and `MFFIncludedTypeLocator`. |
| `srcLocatorInfo` | Locator-specific input. The first two locators accept strings; the included locator expects a type record supplied by a trigger. |
| `srcOutputInfos` | List of output configurations rendered once per selected type. |
| `genOutputInfos` | List of output configurations rendered once for the selected collection. |
| `containingNamespace` | Configuration metadata. For an attribute trigger, it comes from the decorated type; for a file trigger it is derived from the file path when omitted. It does not automatically add a namespace declaration to generated source. |

For grouped-only YAML configurations, set `srcOutputInfos: []`; omitting the list can cause the current generator to fail. See [development status](development-status.md).

For `MFFGenerateSourceAttribute`, the constructor uses `srcLocatorType`, `srcLocatorInfo`, `srcOutputInfo`, and `genOutputInfo`. The last two are JSON strings containing arrays of output configurations. If locator information is omitted or `useSymbolForLocatorInfo` is `true`, the trigger passes the decorated type; see the [attribute trigger](generator-triggers/attribute-generator-trigger.md).

## Output configuration

Each entry in `srcOutputInfos` or `genOutputInfos` is an [MFFBuilderModel](../api/MavFiFoundation.SourceGenerators.Models.MFFBuilderModel.yml):

| Field | Meaning |
| --- | --- |
| `fileNameBuilderInfo` | Required template for the generated source's file name. Names must be unique within the generator's outputs. |
| `sourceBuilderType` | Required source builder name: `MFFScribanBuilder` or `MFFLiquidBuilder` in the default provider. |
| `sourceBuilderInfo` | Required source template. The built-in builders expect a string. |
| `fileNameBuilderType` | Optional file-name builder name. The default provider uses Scriban when this is omitted or blank. |
| `additionalOutputInfos` | Optional key/value data exposed to templates as `outputInfos`. See the [template reference](template-reference.md#additional-output-information). |

The source and file-name builders are independent. If a file-name template uses Liquid-specific syntax, explicitly set `fileNameBuilderType: MFFLiquidBuilder`. Both templates receive the context appropriate to their output: `srcType` for per-type output or `srcTypes` for grouped output.

## Locator information

The [attribute locator](type-locators/attribute-type-locator.md) accepts an attribute's fully qualified name, while the [Dynamic LINQ locator](type-locators/dynamic-linq-type-locator.md) accepts a predicate. By default, both search the compiling project's types.

To supply options, provide a **JSON string** as `srcLocatorInfo`, including when the outer configuration is YAML:

```yaml
srcLocatorType: MFFAttributeTypeLocator
srcLocatorInfo: '{"Attribute2Find":"Example.GenerateExampleAttribute","Types2Exclude":["Example.HiddenWidget"]}'
```

For Dynamic LINQ, use `LinqWhere` instead of `Attribute2Find`:

```yaml
srcLocatorType: MFFDynamicLinqTypeLocator
srcLocatorInfo: '{"LinqWhere":"Name == \"Widget\"","Types2Exclude":["Example.HiddenWidget"]}'
```

`Assemblies2Search` lists referenced assembly names to include, `Types2Exclude` lists fully qualified type names to omit, and `NoSearchProjectTypes: true` excludes project types. The options default to empty lists and `false`. These snippets show locator fields only; add an output configuration and register the file as an additional file.

## External resources

The default resource loader can replace `srcLocatorInfo` or a per-type `sourceBuilderInfo` with the contents of a matching resource. For example:

```yaml
srcLocatorType: MFFAttributeTypeLocator
srcLocatorInfo: Example.GenerateExampleAttribute
srcOutputInfos:
  - fileNameBuilderInfo: '{{ srcType.Name }}Members.g.cs'
    sourceBuilderType: MFFScribanBuilder
    sourceBuilderInfo: 'MFFResourceLoader:WidgetMembers.sbn'
```

Include both the configuration and the template as compiler additional files:

```xml
<ItemGroup>
  <AdditionalFiles Include="Example.CodeGen.yml" />
  <AdditionalFiles Include="WidgetMembers.sbn" />
</ItemGroup>
```

For example, `WidgetMembers.sbn` can contain the contents of `sourceBuilderInfo` from the [template reference](template-reference.md#example-property-metadata). The loader matches the supplied suffix against resource names and uses the first match; use an unambiguous suffix. It throws if no resource matches. The default trigger's resource-loading pass does not replace grouped source templates or file-name templates.

See the [template reference](template-reference.md) for available values and [component guides](introduction.md#how-generation-works) for the generation pipeline.
