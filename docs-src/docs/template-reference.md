# Template Reference

The ready-to-use generator provides [Scriban](builders/scriban-builder.md) and [Liquid](builders/liquid-builder.md) builders. Both render source and file-name templates with the same context; Liquid syntax is provided by Scriban's Liquid support.

## Template context

| Configuration | Variables |
| --- | --- |
| `srcOutputInfos` | `srcType`: one selected type; `outputInfos`: additional output data. |
| `genOutputInfos` | `srcTypes`: the collection of selected types; `outputInfos`: additional output data. |

Use the exact member names shown below, for example `srcType.Name`. The same variables are supplied to source and file-name templates. A grouped template uses `srcTypes`, not `srcType`.

## Type metadata

Each type is an [MFFTypeSymbolRecord](../api/MavFiFoundation.SourceGenerators.Models.MFFTypeSymbolRecord.yml):

| Members | Description |
| --- | --- |
| `Name`, `ContainingNamespace`, `FullyQualifiedName` | The type's name and namespace information. |
| `GenericParameters`, `Constraints` | Text describing generic parameters and constraints. |
| `IsValueType` | Whether the type is a value type. |
| `Properties`, `Fields`, `Methods`, `Attributes` | Collections of metadata records for the type. |

Properties, fields, and methods share [MFFTypeMemberRecord](../api/MavFiFoundation.SourceGenerators.Models.MFFTypeMemberRecord.yml) members including `Name`, `TypeFullyQualifiedName`, `IsInherited`, `IsNullable`, `IsValueType`, `IsGenericCollection`, `DeclaredAccessibilty`, and `Attributes`. `DeclaredAccessibilty` is spelled that way in the current API. Properties also expose `GetMethod` and `SetMethod`; methods expose `Parameters`. Attribute records expose `Name` and `Properties`.

Inspect the linked API types for all members. Templates should account for nullable accessors and for the shape of the types they select; generated identifiers and source must be valid C#.

## Example: property metadata

This Scriban YAML example generates a class containing a constant for each property. Use the marker attribute from [Getting Started](getting-started.md), and add these properties to its `Widget` class:

```csharp
public string Name { get; set; } = "";
public int Count { get; set; }
```

Then use this configuration as an additional `.CodeGen.yml` file:

```yaml
srcLocatorType: MFFAttributeTypeLocator
srcLocatorInfo: Example.GenerateExampleAttribute
srcOutputInfos:
  - fileNameBuilderInfo: '{{ srcType.Name }}Members.g.cs'
    sourceBuilderType: MFFScribanBuilder
    sourceBuilderInfo: |-
      public static class {{ srcType.Name }}Members
      {
      {{ for property in srcType.Properties }}
          public const string {{ property.Name }} = "{{ property.Name }}";
      {{ end }}
      }
```

For this `Widget`, the generated `WidgetMembers` class contains `Name` and `Count` constants. This simple example assumes property names are valid, non-conflicting identifiers in the generated class.

## Additional output information

`additionalOutputInfos` is configured as key/value data, but the built-in builders expose it as a collection of `(string Key, object Value)` tuples rather than a template dictionary. In templates the tuple fields are `Item1` and `Item2`. For example, add this to an output entry:

```yaml
additionalOutputInfos:
  Category: Sample
```

In a Scriban source template, iterate over the entries:

```scriban
{{ for info in outputInfos }}
    public const string {{ info.Item1 }} = "{{ info.Item2 }}";
{{ end }}
```

For the example above, this renders `public const string Category = "Sample";`. Escape or validate values as needed before placing them into generated C#; this simple example assumes safe identifiers and string contents.

For a grouped template, iterate over `srcTypes`; see the [Scriban](builders/scriban-builder.md#generate-one-file-for-the-selected-types) and [Liquid](builders/liquid-builder.md#generate-one-file-for-the-selected-types) examples.
