# Supabase

The backend's database schema, versioned with the app: tables, constraints,
Row Level Security (RLS) policies and storage rules, all written as SQL
migrations.

> **Status:** the local stack is configured. The first migration arrives
> with authentication and the user profile.

## Structure

```
supabase/
├── config.jsonc    Local stack configuration
├── .gitignore      Keeps the CLI's internal state out of Git
├── migrations/     One timestamped SQL file per schema change
├── seed.sql        Test data for the local database only
└── tests/          Database tests (pgTAP), RLS policies first
```

`config.jsonc` and `.gitignore` come from `supabase init`. The other entries
arrive with the first migration. Every setting in `config.jsonc` that differs
from the CLI default carries a `Project choice:` comment explaining why.

## Workflow

Development happens on a local Supabase stack. Prerequisites:

- **Docker Desktop**, with the WSL 2 engine on Windows.
- **Supabase CLI v3** (`scoop install supabase` on Windows). Guides written
  for v2 may use commands or defaults that no longer apply.
- **The firewall rule** described in [Local stack security](#local-stack-security).

```
supabase start                     # start the local stack
supabase stop                      # stop it, keeping its data
supabase migration new <name>      # create an empty migration
supabase db reset                  # rebuild the local database from scratch
supabase test db                   # run the database tests
```

Once started, Studio runs at <http://127.0.0.1:54323> and Mailpit, which
catches the emails sent by local authentication, at <http://127.0.0.1:54324>.
Studio is for inspecting the database only: see
[Migrations are the source of truth](#migrations-are-the-source-of-truth).

`db reset` replays every migration then `seed.sql`, so the local database
always matches the files in this folder.

Once a migration works locally, it is applied to the hosted project with
`supabase link` (once) then `supabase db push`.

## Rules

### Migrations are the source of truth

- **Every schema change is a migration**, written by hand and reviewed in a
  pull request like code. The schema is never edited in Studio or in the
  dashboard; if it happens by mistake, the change is captured with
  `supabase db diff` before anything else.
- **A migration that has been pushed is never edited.** To fix it, write a new
  one.
- `seed.sql` contains fake data only, never real personal data.

### Row Level Security on every table

The anon key ships inside the app, so anyone can call the API directly. RLS
is what actually protects the data.

- **RLS is enabled in the same migration that creates the table.** A table
  without policies denies everything, which is the safe default.
- **Nothing is exposed by default.** `auto_expose_new_tables` is `false`, so a
  new table cannot be reached through the API until its migration grants
  access with `grant`. A forgotten grant fails with "permission denied"
  instead of leaking data. The hosted project must use the same setting.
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

## Local stack security

`supabase start` publishes the stack's ports on every network interface, not
only on `127.0.0.1`. The stack uses well-known default passwords and keys,
and Studio has no authentication: on a shared network, anyone could open the
local database.

Binding the ports to loopback did not work with Docker Desktop on Windows
(CLI 3.5, Docker 29): neither `supabase start --network-id` with a network
created with `com.docker.network.bridge.host_binding_ipv4=127.0.0.1`, nor
Docker's `"ip"` engine setting, changed the published addresses. The ports
are blocked by the Windows firewall instead. It filters connections coming
from other machines, not local ones.

Create the rule once, in an administrator PowerShell:

```powershell
New-NetFirewallRule -DisplayName "Supabase local stack - block inbound" -Direction Inbound -Protocol TCP -LocalPort 54320-54329 -Action Block -Profile Any
```

Check it: Studio opens at <http://127.0.0.1:54323> on this machine, but not
from another device on the same network at `http://<this machine's IP>:54323`.

The app can still reach the local stack:

- **Android emulator:** `http://10.0.2.2:54321`, the emulator's alias for the
  host's loopback.
- **Physical device over USB:** run `adb reverse tcp:54321 tcp:54321`, then use
  `http://127.0.0.1:54321`.

On macOS or Linux, set up an equivalent firewall rule before running the stack
on a shared network. Stop the stack with `supabase stop` when it is not needed.

## Free plan

The project runs on Supabase's free plan. Limits to keep in mind (check the
[pricing page](https://supabase.com/pricing) for current values):

- 500 MB database and 1 GB file storage per project: photos are compressed on
  the device before upload.
- A project with no activity for a week is paused. It keeps its data and can
  be resumed from the dashboard.
