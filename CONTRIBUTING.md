# Contributing to Nota

Nota is a personal learning project, developed by one person in the open.
Issues, questions and suggestions are welcome. For anything larger than a
small fix, please open an issue before a pull request, so we can agree on the
approach first.

This guide describes how changes are made, whoever makes them.

## Setup

See [Getting started](README.md#getting-started) in the README.

## Workflow

1. **Branch from `main`**, named `type/short-description` in kebab-case:
   `feat/journal-entry`, `fix/zero-serving-size`, `docs/fill-readmes`.
2. **Open a draft pull request** as soon as the first commit is pushed, so
   the CI runs on every push.
3. **Work test first.** Write a failing test, make it pass, then commit the
   test and the code together. Every commit passes the CI.
4. **Run the CI checks locally** before pushing:

   ```
   dart format --output=none --set-exit-if-changed .
   flutter gen-l10n
   flutter analyze
   flutter test
   ```

5. **Mark the pull request as ready** once the CI is green and the branch is
   up to date with `main`.
6. **Squash and merge.** The pull request title becomes the commit message on
   `main`, and the branch is deleted automatically.

One pull request covers one coherent change. A feature, its tests and its
documentation go together; an unrelated fix found on the way gets its own
pull request.

## Commit messages and pull request titles

Both follow [Conventional Commits](https://www.conventionalcommits.org/):

```
type(scope): description
```

- **In English, imperative, lowercase, no final period:**
  `feat(domain): compute daily energy target`.
- **Scope** is optional and names the part of the code: `domain`, `ui`,
  `data`, `l10n`, `routing`, `theme`, `supabase`, `android`, `ios`…

| Type | Use for |
|---|---|
| `feat` | A new feature |
| `fix` | A bug fix |
| `refactor` | A code change that neither fixes a bug nor adds a feature |
| `test` | Tests only |
| `docs` | Documentation only |
| `ci` | GitHub Actions and Dependabot (Dependabot uses this prefix) |
| `chore` | Tooling, configuration, lint rules |

## Protected `main`

A ruleset applies to `main`, with no bypass, not even for the owner:

- changes only through a pull request;
- the `analyze-and-test` check must pass, on a branch up to date with `main`;
- linear history (squash merge only);
- no force push and no branch deletion.

## Code style

- `dart format` decides the formatting; the CI rejects unformatted code.
- The lint rules are in `analysis_options.yaml`, with strict typing
  (`strict-casts`, `strict-inference`, `strict-raw-types`).
- Code, names, comments, commit messages and technical documentation are in
  English. The app itself is in English and French.
- Each layer has its own rules, described in its README:
  [domain](lib/domain/README.md), [ui](lib/ui/README.md),
  [data](lib/data/README.md), [l10n](lib/l10n/README.md),
  [supabase](supabase/README.md), [tests](test/README.md).

## Dependencies

- **New packages are added sparingly.** Prefer the Dart and Flutter teams'
  packages; otherwise check the license, the maintenance activity and the
  cost. The project must stay free to build and run.
- The Flutter version is pinned in `pubspec.yaml` only (`environment.flutter`).
  The CI reads it from there.
- GitHub Actions are pinned by commit SHA, with the version in a comment.
  Dependabot updates them weekly in one grouped pull request.

## Security and privacy

- **Never commit a secret.** `.env` is ignored by Git; `.env.example` lists
  the variable names without values. The Supabase `service_role` key never
  appears in the repository, the app or a CI log.
- **No real personal data** in tests, seed data, issues or screenshots.
  Use made-up values.
- **Report a vulnerability privately** through GitHub's
  [private vulnerability reporting](https://github.com/augustin-d2L/nota/security/advisories/new), not in a
  public issue.

## Before marking a pull request as ready

- [ ] Tests cover the change, and the four CI checks pass locally.
- [ ] Every new text is in both ARB files, with a description.
- [ ] Every new screen works in light and dark mode, at large text size, and
      is added to the accessibility test.
- [ ] The README of each affected folder is still accurate.

## License

By contributing, you agree that your contributions are licensed under the
[MIT License](LICENSE).
