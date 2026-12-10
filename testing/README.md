# Testing utilities

Shared code for the tests. Nothing in this folder is a test: `flutter test`
only runs the `*_test.dart` files under `test/`. The test suite and its
conventions are described in [`test/README.md`](../test/README.md).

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
