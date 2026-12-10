# Testing utilities

Shared code for the tests. Nothing in this folder is a test: `flutter test`
only runs the `*_test.dart` files under `test/`.

This folder sits outside `lib/`, so it never ships in the app, and outside
`test/`, so helpers and tests are not mixed. The layout follows Flutter's
[Compass example app](https://github.com/flutter/samples/tree/main/compass_app).

```
testing/
├── nota_app_tester.dart   pumpNotaApp(): starts the app in a widget test
└── fakes/                 In-memory repositories for tests
```

Tests import these files with a relative path, because `package:nota/`
only reaches `lib/`:

```dart
import '../../testing/nota_app_tester.dart';
```

## `pumpNotaApp`

An extension on `WidgetTester` that starts the whole app with controlled
device settings:

| Parameter | Default | Purpose |
|---|---|---|
| `locale` | English | Test each supported language. |
| `brightness` | light | Test the light and dark themes. |
| `textScale` | 1.0 | Test large text (the accessibility test uses 2.0). |
| `location` | `Routes.home` | Open the app on a given screen. |

The screen is 360 × 640 logical pixels, a small phone, so layout overflows
show up early. Every setting is reset after the test, so tests never depend
on each other or on the machine running them.

## Test suite layout

```
test/
├── app_test.dart       App-level behavior: languages, theme, navigation
├── accessibility/      Guidelines checked on every main screen
├── domain/             Unit tests, mirroring lib/domain/
└── ui/                 Widget and unit tests, mirroring lib/ui/
```

## Conventions

- **Tests mirror the code:** `lib/a/b.dart` is tested in `test/a/b_test.dart`.
- **Test first.** A test and the code that makes it pass go in the same
  commit, so every commit on `main` is green.
- **Descriptions read as sentences:** `group` names the class or function,
  `test` states the behavior, for example
  `NutritionFacts constructor proteinG rejects a negative value`.
- **Table-driven tests for invalid input:** a map from label to value
  (`'a negative': -1`, `'a NaN': double.nan`…) looped into one test per
  entry, so every case shows up by name in the results.
- **Doubles are compared with a tolerance** (`closeTo`), never with `==`.
- **Helpers start local.** A helper used by one folder stays next to its tests
  (for example `test/domain/nutrition/nutrient_matchers.dart`). It moves here
  once a second folder needs it.

## Running the tests

```
flutter test                  # everything
flutter test test/domain      # one folder
flutter test --coverage       # writes coverage/lcov.info (not committed)
```

Run `flutter gen-l10n` first on a fresh clone: widget tests need the
generated localizations.
