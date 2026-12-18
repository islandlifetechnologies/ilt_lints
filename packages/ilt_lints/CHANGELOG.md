## 2.3.3

- Bug fixes

## 2.3.2

- Updated `export_library` to ignore files that are `part of` another file or contain the `@IgnoreExport` annotation.
- Added check for `@IgnoreExport` annotation to avoid linting the export for a given file.

## 2.3.1

- Updated minimum plugin version

## 2.3.0

- `sort_widget_parameters` -- Sort `child`, `children`, `builder`, and `itemBuilder` named parameters last (alphabetically) in `Widget` constructors and invocations. Enabled by default, includes a quick fix, and takes priority over `sort_named_parameters`.
- `use_file_system` -- Updated the lint and quick fix to use `fs` from `package:io_ext/io_ext.dart` and to detect and rewrite `Directory.systemTemp` to `fs.systemTempDirectory`.

## 2.2.1

- Updated `sort_widget_functions` to trigger on State objects that build for Widgets.

## 2.2.0

- `sort_widget_functions` -- Sort widget lifecycle and build functions in `Widget` deferring widget-owned functions from `sort_functions_by_scope` and `sort_functions_alphabetically` when enabled.

## 2.1.0

- Added the following rules:
  - `avoid_large_ccn` -- not enabled by default in the published lint set.
  - `prefer_named_parameters` -- Prefer using named parameters when the count exceeds a given number.

## 2.0.4

- Updated README to point to documentation

## 2.0.3

- Updated to use jaspr_lint_builder package for lint validation.

## 2.0.2

- Updated the `valid_json_serializable` lint to check for the "part" declaration as well as linting on a class with an empty body. Both have quick fixes available.

## 2.0.1

- Fix for private classes with nested classes that have @JsonSerializable.
- Fix for skipping over the generated class files for for `prefer_const_constructors` and `prefer_primary_constructors` lint rules.

## 2.0.0

- Pulled last beta version into release.

## 2.0.0-beta6

- Added `prefer_const_constructors` lint rule to encourage marking constructors `const` when a class can be `const` without other changes.
- Added `prefer_primary_constructors` lint rule to encourage the use of Primary Constructors.
- Added `use_clock` lint rule to encourage using the `clock` package instead of `DateTime.now()`.
- Added `use_file_system` lint rule to encourage using the `file_system` package instead of `dart:io`.

## 2.0.0-beta5

- Added `valid_json_serializable` to validate if a file has @JsonSerializable annotation, proper fromJson/toJson factory/methods, with quick fix.

## 2.0.0-beta4

- Updated to have `export_library` take a list for `include` / `exclude` rather than a single string.

## 2.0.0-beta3

- Rolled version and retriggered build due to GH Action issue.

## 2.0.0-beta2

- Added custom `export_library` rule but does not utilize the rule in the default rule set.

## 2.0.0-beta1

- Added custom `sort_fields`, `sort_functions_by_scope`, `sort_functions_alphabetically`, and `sort_named_parameters` lint rules and included them in the default list.

## 1.0.1

- Added `unnecessary_primary_constructor_body` to default rule list.

## 1.0.0+1

- Initial release
