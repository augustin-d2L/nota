# Data layer

Access to the app's data: the Supabase backend (database, authentication,
file storage) and, later, device features. The layer follows the
repositories-and-services pattern from the
[Flutter architecture guide](https://docs.flutter.dev/app-architecture).

> **Status:** nothing here yet. The first repository arrives with
> authentication. This file describes how the layer will be organized.

## Structure

Unlike `ui/`, which is split by feature, this layer is split by type:

```
data/
├── services/       Thin wrappers around one external source each
│   └── models/     JSON shapes of the API (data transfer objects)
└── repositories/   One per kind of data: food, journal, profile…
```

## Services

A service wraps one external source, such as the Supabase database or
storage, and nothing else.

- **Stateless:** no cache, no business logic.
- Returns raw API models from `services/models/`, not domain types.
- Is the only place that imports `supabase_flutter`.

## Repositories

A repository is the source of truth for one kind of data. View models talk to
repositories, never to services.

- Declared as an `abstract interface class` (for example `FoodRepository`)
  with one implementation (`SupabaseFoodRepository`). Tests replace it with a
  fake from `testing/fakes/`.
- Converts API models into domain types (`NutritionFacts`…) before returning
  them. No Supabase type leaves this layer.
- Can combine several services, cache results and map technical errors.

## Rules

- **Dependencies point inward:** `data/` imports `domain/`, never `ui/`.
- **JSON is parsed explicitly.** The analyzer runs with `strict-casts`, so
  every value read from a JSON map is checked and cast on purpose. A row with
  an unexpected shape must fail loudly, not turn into a wrong number.
- **Values stay in the EU reference format:** nutrients per 100 g or 100 ml,
  with kcal and kJ both stored, as in `NutritionFacts`.
- **Only the public key ships with the app.** The Supabase anon key is
  public by design: it ends up in the app binary. Data is protected by
  Row Level Security in the database (see `supabase/`), never by the client.
  The `service_role` key never appears in the app or in this repository.
- **No personal data in logs.** Weights, journal entries and profile details
  are sensitive and must not be printed or sent to a crash report.
- **Fetch only what is needed:** select the columns a screen uses rather than
  whole rows.

## Tests

- Repositories are tested with fake services, so tests never reach the
  network.
- UI tests use fake repositories from `testing/fakes/`.
