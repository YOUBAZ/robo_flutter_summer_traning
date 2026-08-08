# Nirvana Espresso

Task 2 of the Robo Flutter Summer Training: a three screen coffee shop app built
from the provided design.

## Screens

| Screen | What it does |
| --- | --- |
| **Splash** (`lib/screens/splash_screen.dart`) | Brand mark, tagline and loading indicator on the terracotta background. The bean logo is drawn with a `CustomPainter`, so it stays sharp at any size. After 2.5 s it replaces itself with the login screen. |
| **Login** (`lib/screens/login_screen.dart`) | Email / password `Form` with validation (email format, minimum 6 character password), a show/hide password toggle, "Forgot Password?", a Google button and a register link. A valid submit opens the home screen. |
| **Home** (`lib/screens/home_screen.dart`) | Location header, live search, promo banner, category chips and a two column product grid. Adding a coffee increments the badge on the bag tab. |

Reference screenshots of all three screens live in [`test/goldens/`](test/goldens).

## Project layout

```
lib/
  core/        app_colors.dart, app_theme.dart   – palette and ThemeData
  data/        coffee_data.dart                  – static catalogue
  models/      coffee.dart                       – product model
  screens/     splash / login / home
  widgets/     bean_logo, app_text_field, coffee_card, bottom_nav_bar
assets/
  fonts/       Poppins + Pacifico
  images/      product photos, promo banner, Google logo
```

Navigation uses named routes declared in `lib/main.dart` (`/`, `/login`,
`/home`). There are no third party dependencies — everything is stock Flutter.

## Running

```bash
flutter pub get
flutter run
```

## Tests

```bash
flutter test
```

Eight widget tests cover the splash handover, form validation, search, the
category filter, the cart badge and the bottom navigation.

The golden (screenshot) tests are skipped by default because pixel comparisons
only reproduce on the machine that generated them. Run or refresh them with:

```bash
flutter test --run-skipped --update-goldens test/golden_test.dart
```

## Notes

- The product photos are Unsplash images bundled as assets, so the app works
  offline.
- Login is UI only; there is no backend behind it and no credentials are stored.
