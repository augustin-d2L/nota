# Supabase

The backend's database schema, versioned with the app: tables, constraints,
Row Level Security (RLS) policies and storage rules, all written as SQL
migrations.

> **Status:** nothing here yet. The first migration arrives with
> authentication and the user profile.

## Structure

The [Supabase CLI](https://supabase.com/docs/guides/local-development) will
create this layout with `supabase init`:

```
supabase/
├── config.toml     Local stack configuration
├── migrations/     One timestamped SQL file per schema change
├── seed.sql        Test data for the local database only
└── tests/          Database tests (pgTAP), RLS policies first
```

## Workflow

Development happens on a local Supabase stack, which needs Docker:

```
supabase start                     # start the local stack
supabase migration new <name>      # create an empty migration
supabase db reset                  # rebuild the local database from scratch
supabase test db                   # run the database tests
```

`db reset` replays every migration then `seed.sql`, so the local database
always matches the files in this folder.

Once a migration works locally, it is applied to the hosted project with
`supabase link` (once) then `supabase db push`.

## Rules

### Migrations are the source of truth

- **Every schema change is a migration**, written by hand and reviewed in a
  pull request like code. If something is changed in the dashboard, it is
  captured with `supabase db diff` before anything else.
- **A migration that has been pushed is never edited.** To fix it, write a new
  one.
- `seed.sql` contains fake data only, never real personal data.

### Row Level Security on every table

The anon key ships inside the app, so anyone can call the API directly. RLS
is what actually protects the data.

- **RLS is enabled in the same migration that creates the table.** A table
  without policies denies everything, which is the safe default.
- **One policy per operation** (`select`, `insert`, `update`, `delete`),
  restricted to the `authenticated` role.
- **Personal data is owner-only:** profile, journal, weight, saved meals and
  recipes are readable and writable only by their owner, unless explicitly
  shared.
- Policies call `(select auth.uid())` rather than `auth.uid()`, so Postgres
  evaluates it once per query instead of once per row
  ([RLS performance guide](https://supabase.com/docs/guides/database/postgres/row-level-security#rls-performance-recommendations)).
  Columns used in policies, such as `user_id`, are indexed.
- **Roles never come from `user_metadata`**, which users can edit themselves.
  The admin role will be stored where only the server can write it.
- Storage buckets (food photos) get policies too, on `storage.objects`.
- Every policy has a test in `tests/` that checks both what a user can do and
  what they cannot.

### Data rules

- **Constraints mirror the domain:** nutrient values are checked as
  non-negative in the database too, because the client cannot be trusted.
- **Names follow the Dart code**, in `snake_case`: plural table names
  (`foods`, `journal_entries`) and units in column names (`energy_kcal`,
  `protein_g`).
- Nutrients are stored per 100 g or 100 ml, with kcal and kJ in separate
  columns.

### Keys

- The **anon key** is public by design and is the only key the app uses.
- The **`service_role` key** bypasses RLS. It never appears in the app, in
  this repository or in a CI log.

## Free plan

The project runs on Supabase's free plan. Limits to keep in mind (check the
[pricing page](https://supabase.com/pricing) for current values):

- 500 MB database and 1 GB file storage per project: photos are compressed on
  the device before upload.
- A project with no activity for a week is paused. It keeps its data and can
  be resumed from the dashboard.
