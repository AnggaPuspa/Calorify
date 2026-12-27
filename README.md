<p align="center">
  <img src="assets/brand/calorify_icon.svg" width="96" alt="Calorify icon">
</p>

<h1 align="center">Calorify</h1>

<p align="center">
  An offline Flutter app that calculates daily calorie needs (BMR and TDEE) and logs meals, remaining calories, and body weight.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-%3E%3D3.47.0-02569B?logo=flutter&logoColor=white">
  <img alt="Dart" src="https://img.shields.io/badge/Dart-%5E3.14.0-0175C2?logo=dart&logoColor=white">
  <img alt="Platforms" src="https://img.shields.io/badge/Platforms-Android%20%7C%20iOS-555555">
  <img alt="Storage" src="https://img.shields.io/badge/Storage-SQLite%20(sqflite)-003B57?logo=sqlite&logoColor=white">
</p>

Calorify walks you through a short profile setup (sex, age, height, weight, activity level, and goal), calculates your basal metabolic rate, total daily energy expenditure, and daily calorie target, then lets you log food per meal session and track your weight over time. All data is stored locally in a SQLite database on the device. The app interface is in Indonesian.

## Screenshots

### Onboarding

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/01-start.jpg" width="200" alt="Start"><br><sub>Start</sub></td>
    <td align="center"><img src="docs/screenshots/02-physical-data.jpg" width="200" alt="Physical data"><br><sub>Physical data</sub></td>
    <td align="center"><img src="docs/screenshots/03-activity-goal.jpg" width="200" alt="Activity and goal"><br><sub>Activity and goal</sub></td>
    <td align="center"><img src="docs/screenshots/04-target-ready.jpg" width="200" alt="Daily target ready"><br><sub>Daily target ready</sub></td>
  </tr>
</table>

### Daily log

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/05-today.jpg" width="200" alt="Today"><br><sub>Today</sub></td>
    <td align="center"><img src="docs/screenshots/06-quick-add.jpg" width="200" alt="Quick add"><br><sub>Quick add</sub></td>
    <td align="center"><img src="docs/screenshots/07-log-food.jpg" width="200" alt="Log food"><br><sub>Log food</sub></td>
    <td align="center"><img src="docs/screenshots/08-calorie-history.jpg" width="200" alt="Calorie history"><br><sub>Calorie history</sub></td>
  </tr>
</table>

### Weight

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/09-weight.jpg" width="200" alt="Weight"><br><sub>Weight</sub></td>
    <td align="center"><img src="docs/screenshots/10-weight-history.jpg" width="200" alt="Weight history"><br><sub>Weight history</sub></td>
    <td align="center"><img src="docs/screenshots/11-add-weight.jpg" width="200" alt="Add weight"><br><sub>Add weight</sub></td>
  </tr>
</table>

### Profile

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/12-profile.jpg" width="200" alt="Profile"><br><sub>Profile</sub></td>
    <td align="center"><img src="docs/screenshots/13-edit-physical.jpg" width="200" alt="Edit physical data"><br><sub>Edit physical data</sub></td>
    <td align="center"><img src="docs/screenshots/14-edit-goal.jpg" width="200" alt="Edit goal"><br><sub>Edit goal</sub></td>
    <td align="center"><img src="docs/screenshots/15-edit-activity.jpg" width="200" alt="Edit activity level"><br><sub>Edit activity level</sub></td>
  </tr>
</table>

## Features

**Onboarding and calorie target**
- Setup flow: start screen, physical data (sex, age, height, weight), activity level and goal, then a summary showing the daily target, BMR, and TDEE.
- Four activity levels: rare (1.2), light (1.375), moderate (1.55), and heavy (1.725).
- Goals: maintain weight (target equals TDEE) or lose weight (TDEE minus 500 kcal).
- For the lose-weight goal, the target never drops below 1,200 kcal for women or 1,500 kcal for men. When this floor applies, the profile shows the original target next to the minimum.
- Input is validated before it reaches the calculation, with error messages that name the invalid field.

**Food logging**
- The Today screen shows remaining calories, the daily target, calories eaten, and meals grouped by session: breakfast, lunch, snack, and dinner.
- Quick add: tapping a session opens a bottom sheet of favorite foods; an added item can be undone.
- Full log page: search favorites by name, add from recently eaten meals, or enter a meal manually (name and calories) with an option to save it to favorites.
- Five starter favorites are added the first time the food log is opened: nasi putih, telur rebus, pisang, tempe goreng, and es teh manis.
- Swipe a meal session on Today to delete all of its entries for that day, after a confirmation dialog.

**Calorie history**
- Day, week, and month views.
- Week and month views show a bar chart, the daily average, and how many days were at or below the target.
- Day view lists the entries of the selected day and allows deleting them.

**Weight tracking**
- Log body weight with a date.
- Line chart of weight over time, with a trend pill showing the change between the first and latest entry.
- BMI calculated from the latest weight and the profile height, with a category label (underweight, healthy, overweight, obesity).
- The starting weight from onboarding is saved as the first weight entry. A full history page lists every entry.

**Profile**
- Shows the daily target, BMR, TDEE, and body data.
- Edit physical data, activity level, or goal; the daily target is recalculated after each change.
- Delete all data (profile, meals, favorites, and weight) and start over.

**Other**
- Animated launch screen with the Calorify wordmark.
- Plus Jakarta Sans bundled with the app; runtime font fetching is disabled.
- Design built from a two-layer token system (primitive palette and semantic colors) with shared components.

## How the calorie target is calculated

The formulas are implemented in `lib/features/calorie_target/logic/`.

**BMR** uses the Mifflin-St Jeor equation (`basal_metabolic_rate.dart`, `calorie_factors.dart`):

```text
BMR = 10 × weight(kg) + 6.25 × height(cm) − 5 × age(years) + 5      (male)
BMR = 10 × weight(kg) + 6.25 × height(cm) − 5 × age(years) − 161    (female)
```

BMR is kept unrounded.

**TDEE** multiplies BMR by the activity factor and rounds to the nearest whole number (`daily_energy_expenditure.dart`):

```text
TDEE = round(BMR × activity factor)

rare = 1.2    light = 1.375    moderate = 1.55    heavy = 1.725
```

**Daily target** depends on the goal (`calorie_target_for.dart`):

| Goal | Target |
| --- | --- |
| Maintain weight | TDEE |
| Lose weight | TDEE − 500, raised to 1,200 kcal (female) or 1,500 kcal (male) if lower |
| Gain weight | TDEE + 500 |

The gain-weight goal is supported by the calculation and storage layers, but the onboarding and profile screens currently offer only maintain and lose weight.

**Remaining calories** on Today is `target − eaten` (`remaining_calories.dart`).

**BMI** is `weight(kg) / height(m)²`, with categories below 18.5, 18.5–25, 25–30, and 30 or above (`lib/features/weight_history/logic/body_mass_index.dart`).

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter (Dart SDK `^3.14.0`) |
| Local database | `sqflite` |
| UI | `material_ui` |
| Icons and brand assets | `flutter_svg` |
| Typography | Plus Jakarta Sans via `google_fonts`, bundled in `assets/fonts/` |
| Tests | `flutter_test`, `sqflite_common_ffi` for database tests without a device |
| Platforms | Android, iOS (deployment target 15.0) |

## Architecture

The code follows a feature-first layout with MVVM. Each feature owns its `logic/` (pure business rules, no UI imports), `view_model/` (state), and `view/` (`pages/` and `sections/`). Features expose a public contract file (for example `food_log.dart`) and do not import another feature's internal files. Shared code lives in `shared/`, and app wiring (database, routes, shell) lives in `app/`. The conventions are written down in `.cursor/rules/`.

```text
lib/
├── main.dart
├── app/                      # database, launch gate, tab shell, routes, profile edits
├── features/
│   ├── calorie_target/       # BMR, TDEE, daily target
│   │   └── logic/
│   ├── favorite_food/        # favorite meals
│   │   ├── logic/
│   │   └── storage/
│   ├── food_log/             # Today, log food, calorie history
│   │   ├── logic/
│   │   ├── storage/
│   │   ├── view_model/
│   │   └── view/{pages,sections}/
│   ├── launch/               # animated launch screen
│   ├── onboarding/           # start, physical data, activity & goal, target ready
│   ├── profile/              # profile and edits
│   └── weight_history/       # weight log, BMI, trend
└── shared/
    ├── design/               # tokens, typography, icons, components
    ├── format/               # number and date formatting
    └── storage/              # calendar day helpers
```

The SQLite database (`calorify.db`, schema version 2) has four tables: body profile, meals, weight entries, and favorite meals.

## Getting started

### Prerequisites

- Flutter with Dart SDK 3.14.0 or newer (`pubspec.lock` requires Flutter 3.47.0 or newer)
- Android Studio or Xcode, plus a device or emulator

### Run

```bash
git clone https://github.com/AnggaPuspa/Calorify.git
cd Calorify
flutter pub get
flutter run
```

### Test and analyze

```bash
flutter analyze
flutter test
```

### Build an Android APK

```bash
flutter build apk --release
```

The APK is written to `build/app/outputs/flutter-apk/`. The release build currently uses the debug signing config, so it is suitable for testing but not for store distribution.

## Author

**Angga Puspa**  
Portfolio: [anggapuspa.web.id](https://www.anggapuspa.web.id) · GitHub: [@AnggaPuspa](https://github.com/AnggaPuspa)

## License

This repository does not include a license file. Plus Jakarta Sans is distributed under the SIL Open Font License 1.1 (`assets/fonts/OFL.txt`).
