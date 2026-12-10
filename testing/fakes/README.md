# Fakes

In-memory implementations of the repositories in `lib/data/`, used by widget
and view model tests instead of the real backend.

> **Status:** nothing here yet. The first fake arrives with the first
> repository.

## Why fakes rather than mocks

A **fake** is a small working implementation: it stores data in a list or a
map and behaves like the real repository, without the network. A **mock**
records calls and checks that specific methods were called.

Fakes are preferred here because:

- tests check **results** (what the screen shows), not **how** the code got
  there, so they survive refactoring;
- they need no extra package and no code generation;
- one fake serves every test that needs that repository.

The trade-off: a fake must be kept up to date with its interface. The
compiler enforces it, because every fake `implements` the repository's
interface.

## Conventions

- **One fake per repository:** `FakeFoodRepository implements FoodRepository`,
  in `fake_food_repository.dart`.
- **Starting data through the constructor**, so each test sets up exactly the
  state it needs.
- **Same contract as the real implementation.** If the real repository
  rejects an input or returns items in a given order, the fake does the same.
  Otherwise tests pass against behavior the app will never see.
- **Failures on demand:** a fake can be told to fail, so tests can cover error
  states and not only the happy path.
- **No network, no real delays.** Tests stay fast and deterministic.
