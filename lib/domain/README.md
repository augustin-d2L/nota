# Domain layer

Business rules of Nota, written in pure Dart: nutrition maths, energy targets
and profile rules. No I/O, no state, no Flutter.

The rest of the app depends on this layer, never the other way around:
`ui/` and `data/` import `domain/`, and `domain/` imports nothing outside itself.

## Rules

- **Pure Dart only.** No `package:flutter` and no `dart:ui`. The CI enforces it
  (step *Ensure domain layer is pure Dart* in `.github/workflows/ci.yml`).
  This keeps the rules fast to test and reusable outside the mobile app,
  for example in the future moderation web app.
- **No user-facing text.** Invalid input throws an `ArgumentError` with a
  developer-oriented message. Such an error means a bug: the UI must validate
  user input first and show its own localized message. Constants such as
  `minimumSupportedAgeYears` are public so the UI can apply the same limits.
- **Immutable value objects.** `final class`, `final` fields, validation in the
  constructor and value equality (`==` and `hashCode`). An instance that exists
  is always valid.
- **Units in names.** Every quantity carries its unit as a suffix: `energyKcal`,
  `energyKj`, `proteinG`, `weightKg`, `heightCm`, `ageYears`. Metric only.
- **No rounding.** Values stay as `double` at full precision. Rounding is a
  display concern and belongs to the UI.

## Contents

| Folder | File | Purpose |
|---|---|---|
| `nutrition/` | `nutrition_facts.dart` | `NutritionFacts`: nutrient values per 100 g or 100 ml (EU reference amount). `fromLabel` converts a label to that reference. `amountFor` gives the nutrients in a consumed quantity. |
| | `nutrient_amounts.dart` | `NutrientAmounts`: absolute nutrients of a consumed quantity. `+` and `sum()` build meal and daily totals. |
| | `energy.dart` | kcal ↔ kJ conversion (1 kcal = 4.184 kJ). |
| | `nutrient_validation.dart` | Shared check: a nutrient value must be finite and ≥ 0. |
| `goals/` | `energy_requirements.dart` | Basal metabolic rate, maintenance energy and daily energy target. |
| `profile/` | `age.dart` | Age in full years from a birth date. |

## Design decisions

### Per-100 values and consumed amounts are two types

`NutritionFacts` (per 100 g/ml) and `NutrientAmounts` (absolute amounts) have
the same fields but are separate types. Adding a "per 100 g" value to a daily
total is a classic bug in calorie trackers; with two types, the compiler
rejects it. The only way from one to the other is `amountFor(quantity)`.

### Both kcal and kJ are stored

EU Regulation 1169/2011 (Annex XIV) computes kJ and kcal separately, with
their own factor for each nutrient (for example 17 kJ and 4 kcal per gram of
protein). On a real label, kJ is therefore not exactly kcal × 4.184. Storing
both keeps a food record faithful to the photo of its label.

`fromLabel` only uses the 4.184 factor when the label gives a single energy
unit. kcal is the reference unit for goal calculations.

### Labels are normalized on input

`fromLabel(per: 30, ...)` accepts a label expressed for any reference amount,
such as "per 30 g serving" on North American labels, and scales every value to
100 g or 100 ml. Whether the reference unit is grams or millilitres is not part
of `NutritionFacts`: it will belong to the food record.

## Formulas and sources

### Basal metabolic rate: Mifflin-St Jeor

```
BMR (kcal/day) = 10 × weightKg + 6.25 × heightCm − 5 × ageYears + s
```

with `s` = +5 for males and −161 for females. For `BmrSex.unspecified`, Nota
uses the midpoint, −78. This is a project choice, not part of the original
equation.

The equation was established on adults, so `basalMetabolicRateKcal` rejects
ages below `minimumSupportedAgeYears` (18).

> Mifflin MD, St Jeor ST, Hill LA, Scott BJ, Daugherty SA, Koh YO.
> *A new predictive equation for resting energy expenditure in healthy
> individuals.* Am J Clin Nutr. 1990;51(2):241–247.

### Maintenance energy

`maintenanceEnergyKcal` multiplies the BMR by the `ActivityLevel` factor, from
1.2 (sedentary) to 1.9 (extra active). These are the multipliers commonly used
with BMR equations.

### Daily energy target

```
target (kcal/day) = maintenance + weeklyWeightChangeKg × 7700 / 7
```

A positive weekly change means weight gain, a negative one weight loss.
For example, losing 0.5 kg per week removes 550 kcal per day.

The 7,700 kcal/kg figure is the metric form of the "3,500 kcal per pound"
rule from Wishnofsky (1958). It is a **static** approximation: Hall et al.
(2011) showed that it overestimates long-term weight change, because energy
expenditure adapts as weight changes. Nota accepts this limit because the
target is a starting point that the user can edit and that will be
recalculated as their weight changes.

> Wishnofsky M. *Caloric equivalents of gained or lost weight.*
> Am J Clin Nutr. 1958;6:542–546.
>
> Hall KD, Sacks G, Chandramohan D, et al. *Quantification of the effect of
> energy imbalance on bodyweight.* Lancet. 2011;378(9793):826–837.

### Age

`ageOn` counts full years and only uses the calendar date, not the time of
day. Someone born on February 29 has their birthday on March 1 in common
years. A birth date after `today` is rejected.

## Tests

- `test/domain/` mirrors this folder: one test file per source file.
- Every validation rule has rejection tests for negative, infinite and NaN
  values.
- Doubles are compared with a tolerance (1e-9) through `expectFacts` and
  `expectAmounts` in `test/domain/nutrition/nutrient_matchers.dart`.

Run the domain tests only:

```
flutter test test/domain
```

## Adding a rule

1. Write the test first, in the mirrored path under `test/domain/`.
2. Keep the code pure Dart, with the unit in every quantity's name.
3. Validate inputs in the constructor or at the top of the function, and
   throw an `ArgumentError` naming the faulty parameter.
4. Cite the source of any formula or constant in a doc comment, and add it to
   the *Formulas and sources* section above.
