---
paths:
  - "**/*.dart"
  - "pubspec.yaml"
  - "analysis_options.yaml"
---

# Flutter / Dart conventions

## Tooling
- If the Dart MCP server is connected, prefer its tools (`dart_format`, `dart_fix`, `analyze_files`, `run_tests`, `pub`, `pub_dev_search`)
- Otherwise: `dart format .`, `dart fix --apply`, `flutter analyze`, `flutter test`, `flutter pub add [dev:]<pkg>`
- After changing annotated files: `dart run build_runner build --delete-conflicting-outputs`
- Lints: `flutter_lints` + `riverpod_lint`; explain the benefit when adding a pub.dev dependency

## Code
- Effective Dart; lines ≤ 80 chars; `snake_case` files
- Sound null safety: avoid `!` unless the value is guaranteed non-null
- Prefer exhaustive `switch` expressions, pattern matching, records for multiple return values
- `const` constructors wherever possible
- Small private `Widget` classes instead of helper methods returning widgets; split large `build()` methods
- No expensive work in `build()`; use `compute()` for heavy work (e.g. big JSON parsing)
- Long lists: `ListView.builder` / `SliverList`
- Logging: `package:logging`, never `print`
- `///` doc comments on public APIs only; explain why, not what

## Architecture
- MVVM, layered: presentation / domain / data / core; feature-based folders in larger apps
- Repositories/services abstract data sources
- Routing: `go_router` (deep links, auth redirects via `redirect`); plain `Navigator` only for dialogs/short-lived screens
- JSON: `json_serializable` with `fieldRename: FieldRename.snake`

## State management (Riverpod 3)
- Always code generation with `@riverpod`; `Notifier` / `AsyncNotifier` for mutable state, `@riverpod` functions for derived state
- Functional providers take a plain `Ref` (no generated `XxxRef` types in Riverpod 3)
- `@Riverpod(keepAlive: true)` for singletons
- In async methods, check `if (!ref.mounted) return;` before updating state
- Run `dart run custom_lint` before committing

## Testing
- Arrange-Act-Assert; `package:checks` for assertions
- Unit tests for domain/data/state, widget tests for UI, `integration_test` for end-to-end flows
- Prefer fakes/stubs; if mocks are needed use `mocktail` (no codegen for mocks)

For UI, theming, typography and accessibility work, use the `flutter-ui-design` skill.
