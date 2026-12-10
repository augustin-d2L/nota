# Localization

Every text shown in the app, in English and French, generated with Flutter's
[gen-l10n](https://docs.flutter.dev/ui/internationalization).

## Files

| File | Role |
|---|---|
| `app_en.arb` | **Template.** Every key with its English text and a `description`. |
| `app_fr.arb` | French translations. Keys only, no descriptions. |
| `generated/` | Dart code built by `flutter gen-l10n`. Not committed. |

`l10n.yaml` (at the project root) sets two options:

- `nullable-getter: false`: `AppLocalizations.of(context)` never returns
  `null`, so no `!` is needed in widgets.
- `required-resource-attributes: true`: every key of the template must have
  an `@key` entry with a `description`, or generation fails.

These files only hold interface text. Food names are data: their
translations live in the database.

## Adding a text

1. Add the key to `app_en.arb`, with a `description` that tells the
   translator where the text appears and any constraint ("One short word").
2. Add the French text to `app_fr.arb`.
3. Run `flutter gen-l10n`.
4. Use it in the widget: `AppLocalizations.of(context).myKey`.

Keys follow the pattern *context + meaning + kind*: `homeEmptyMessage`,
`navHomeLabel`, `notFoundHomeButton`.

## Rules

- **Never build a sentence by concatenation.** Word order differs between
  languages: use a placeholder (`"{count} foods"`) and let each translation
  place it.
- **Plurals use ICU syntax**, never an `if` in Dart:
  `{count, plural, one{1 food} other{{count} foods}}`. French and English do
  not split the same way: in French, 0 takes the singular (« 0 aliment »).
- **Numbers and dates are formatted for the locale** with `intl`
  (`NumberFormat`, `DateFormat`). French uses a decimal comma and a narrow
  no-break space between thousands. The bundled font lacks that space, so
  it is drawn with a system font.
- **A no-break space joins a number and its unit** (`100 g`, `250 kcal`), so
  they never end up on two lines.
- **Energy shows both units** where the space allows: kcal and kJ, as on EU
  labels.

## Tone

### Both languages

- **Inform, never judge.** The app states facts ("320 kcal left"), it does
  not grade them: no "too much", no "bad day", no guilt. Encouraging messages
  are welcome.
- **Short and active.** One idea per sentence, verbs rather than nouns
  ("Add a food", not "Food addition").
- **Sentence case** for titles, labels and buttons: "Back to home", not
  "Back To Home".

### French

- **Tutoiement:** « Ajoute un aliment », « Ton objectif ».
- **No gendered agreement about the user.** Rephrase rather than choose a
  gender or use the median dot, which screen readers read badly:
  « Connexion réussie » rather than « Tu es connecté·e ».
- French typography: a no-break space before `:` `;` `?` `!` and inside
  « guillemets ».

### English

- **Second person**, plain words, contractions are fine ("doesn't").
- **Gender-neutral by default:** "they" when a pronoun is needed.

## Adding a language

1. Copy `app_fr.arb` to `app_<code>.arb` and translate it.
2. Add the language code to `CFBundleLocalizations` in
   `ios/Runner/Info.plist`. Android needs no change.
3. Run the tests: the accessibility test already loops over every supported
   language, at large text size.
