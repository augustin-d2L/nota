# UI layer

Everything the user sees: screens, widgets and themes. The layer follows the
MVVM pattern from the
[Flutter architecture guide](https://docs.flutter.dev/app-architecture).

Widgets only display state and forward user actions. Calculations belong to
`domain/`, and data access will belong to the repositories in `data/`.

## Structure

```
ui/
├── core/              Shared by every feature
│   ├── themes/        Theme, colors, dimensions, text styles
│   └── widgets/       Shared widgets (navigation shell, not-found screen)
└── <feature>/         One folder per feature: home, journal, foods
    └── widgets/       Screens and widgets of the feature
```

Each feature will also get a `view_models/` folder when its first view model
is written.

Routing lives outside this layer, in `lib/routing/`: `Routes` holds the paths
and `createRouter` builds the `GoRouter`. The three main tabs use a
`StatefulShellRoute.indexedStack`, so each tab keeps its state when the user
switches tabs.

## Screens and view models

The current screens are stateless placeholders. Once a screen needs state, it
gets one view model:

- the view model extends `ChangeNotifier`, exposes the screen's state and the
  actions the screen can trigger;
- it receives its repositories through its constructor, so tests can pass
  fakes (see `testing/fakes/`);
- the screen listens to it and rebuilds; it never calls a repository itself.

The view models will be provided with the `provider` package, added together
with the first repository.

## Rules

### Text and localization

- **No hard-coded user-facing text.** Every string comes from
  `AppLocalizations.of(context)`, by convention stored in a local `l10n`.
- Strings are added to `lib/l10n/app_en.arb` (the template) with a
  `description` for translators, then to `app_fr.arb`. Keys follow the pattern
  *context + meaning + kind*, for example `homeEmptyMessage`, `navHomeLabel`
  or `notFoundHomeButton`.
- The generated code in `lib/l10n/generated/` is not committed: run
  `flutter gen-l10n` after changing an ARB file.
- Errors thrown by `domain/` are never shown as they are. The UI validates user
  input first and shows its own localized messages.

### Theme and colors

- **No color literals in widgets.** Colors come from
  `Theme.of(context).colorScheme` or `NotaColors.of(context)`. The brand
  indigo (#3047A8) only appears in `app_theme.dart`, as the seed of both color
  schemes.
- The app follows the system light or dark mode. Every screen must work in
  both.
- `NotaColors` holds the colors Material does not provide:
  - **macro colors** (`protein`, `carbohydrate`, `fat`) are for graphics only,
    such as bars and dots, never for text. The macro's name is always written
    next to them, in `onSurface`;
  - **`positive`** (amber) is reserved for encouraging messages and is
    readable as text.
- No red/green code to judge an intake: the app informs, it does not grade.
- The font, Plus Jakarta Sans, is bundled and set in the theme. Numbers that
  change or line up in columns use tabular figures: `style.tabular`
  (`text_styles.dart`).
- Shared dimensions, such as the 16 px corner radius, live in `Dimens`.

### Accessibility

- Every tappable element has a label and a touch target of at least
  48 × 48 dp. An icon-only button needs a `tooltip` or a semantic label.
- Layouts must hold at twice the default text size: no fixed height around
  text; let it wrap or scroll.
- Information is never carried by color alone.

## Tests

- Widget tests start the app with `tester.pumpNotaApp()`
  (`testing/nota_app_tester.dart`), which sets the locale, the brightness, the
  text scale and the start location on a 360 × 640 small-phone screen.
- `test/accessibility/main_screens_accessibility_test.dart` checks every
  screen in its `screens` list against Flutter's text-contrast and
  tap-target guidelines in both themes, and at 2× text in each language.
  **Add every new screen to that list.**
- `test/ui/core/themes/` checks the contrast ratios of `NotaColors` against
  the real surface of each theme (macros ≥ 3:1, `positive` ≥ 4.5:1, macros
  ≥ 1.4:1 from each other) and the tabular figures of the font.

These automated checks do not replace a manual pass with TalkBack or
VoiceOver.

## Adding a screen

1. Add its path to `Routes` and a `GoRoute` to `createRouter`.
2. Create `ui/<feature>/widgets/<name>_screen.dart`.
3. Add its strings to both ARB files, with descriptions.
4. Take colors, text styles and dimensions from the theme.
5. Add it to the `screens` list of the accessibility test, and write widget
   tests for its behavior.
6. Check it on a device in light and dark mode, in French and English, with
   large text and a screen reader.
