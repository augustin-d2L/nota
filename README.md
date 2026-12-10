# Nota

A free, ad-free and open-source calorie and macronutrient tracker for Android
and iOS, built with Flutter. Nutrition values follow the EU standard:
per 100 g or 100 ml, in kcal and kJ.

[![CI](https://github.com/augustin-d2L/nota/actions/workflows/ci.yml/badge.svg)](https://github.com/augustin-d2L/nota/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

> **Status: early development.** The technical foundation is in place; the
> first features are being built. The app is not usable yet.

## Why Nota

- **Free, without ads.** If the app is ever published, it will be funded by
  donations.
- **EU nutrition format.** Every food is stored per 100 g or 100 ml, even
  when its label uses servings: the app converts it on input.
- **Its own food database,** fed by its users and moderated, with barcode
  scanning and label photos to check the values.
- **Fast logging.** Every flow is kept as short as possible: logging friction
  is the main reason people give up on calorie tracking.
- **Privacy by design.** Food logs and weight are sensitive data: each user
  can only read their own, and can export or delete everything.

## Roadmap

| Phase | Content | Status |
|---|---|---|
| 1. Personal MVP | Account and profile, food creation with label conversion, barcode scanning, daily journal, calorie and macro dashboard, calculated energy target | In progress |
| 2. Comfort | Recipes with raw/cooked yield, saved meals, favorites and recent foods, weight tracking, statistics, import of the CIQUAL food table | Planned |
| 3. Family | Contributions from other users, moderation web app, sharing of recipes and meals, label OCR on the device | Planned |
| 4. Publication | Legal compliance, privacy policy, donations, store release | Maybe |

**Done so far:** nutrition and energy rules in the domain layer, English and
French localization, light and dark themes, tab navigation, automated
accessibility tests, and a CI that checks every pull request.

## Tech stack

| Area | Choice |
|---|---|
| App | Flutter and Dart, for Android and iOS |
| Navigation | go_router |
| Localization | gen-l10n (English and French) |
| State management | `ChangeNotifier` with provider *(planned)* |
| Backend | Supabase: PostgreSQL, authentication, storage, Row Level Security *(planned)* |
| CI | GitHub Actions, with actions pinned by SHA and updated by Dependabot |

## Architecture

The app follows the MVVM architecture recommended by the
[Flutter architecture guide](https://docs.flutter.dev/app-architecture), with
a pure Dart domain layer for the nutrition rules.

```
lib/
├── ui/        Screens, widgets and themes, by feature      → ui/README.md
├── domain/    Business rules in pure Dart                  → domain/README.md
├── data/      Repositories and services                    → data/README.md
├── routing/   Routes and router
└── l10n/      Translations and tone guide                  → l10n/README.md
supabase/      Database migrations and RLS policies         → supabase/README.md
test/          Test suite                                   → test/README.md
testing/       Shared test helpers and fakes                → testing/README.md
```

`ui/` and `data/` depend on `domain/`, never the other way around. The CI
fails if `domain/` imports Flutter.

## Getting started

### Prerequisites

- **Flutter 3.47.9**, the exact version pinned in `pubspec.yaml`
  (`environment.flutter`).
- An Android device or emulator. Building for iOS requires a Mac with Xcode.

No backend is needed yet.

### Run the app

```
git clone https://github.com/augustin-d2L/nota.git
cd nota
flutter pub get
flutter gen-l10n
flutter run
```

`flutter gen-l10n` is required on a fresh clone: the generated localization
code is not committed.

## Quality

Every pull request runs these checks, which can also be run locally:

```
dart format --output=none --set-exit-if-changed .
flutter gen-l10n
flutter analyze
flutter test
```

- **Strict analysis:** `strict-casts`, `strict-inference` and
  `strict-raw-types`, plus extra lint rules.
- **Unit tests** for every domain rule, including invalid inputs.
- **Accessibility tests** on every screen: text contrast and touch targets in
  both themes, and layouts at twice the default text size in both languages.
- **Protected `main`:** changes only through pull requests with a green CI,
  squash-merged into a linear history.

## Contributing

Issues and suggestions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md)
for the workflow and conventions.

## Credits

- [Plus Jakarta Sans](https://github.com/tokotype/PlusJakartaSans), licensed
  under the SIL Open Font License 1.1.

## License

[MIT](LICENSE) © 2026 Augustin Dellisse
