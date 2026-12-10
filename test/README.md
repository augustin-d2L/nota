# Tests

The test suite of Nota, run with `flutter test`. Shared helpers and fakes
live in [`testing/`](../testing/README.md).

## Layout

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
- **Widget tests start the app with `pumpNotaApp`** and set the locale,
  theme and text scale explicitly, so they never depend on the machine
  running them.
- **Helpers start local.** A helper used by one folder stays next to its tests
  (for example `domain/nutrition/nutrient_matchers.dart`). It moves to
  `testing/` once a second folder needs it.

## Running the tests

```
flutter test                  # everything
flutter test test/domain      # one folder
flutter test --coverage       # writes coverage/lcov.info (not committed)
```

Run `flutter gen-l10n` first on a fresh clone: widget tests need the
generated localizations.
