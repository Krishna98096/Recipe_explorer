# Recipe Explorer

**Good food, one recipe away.**

Recipe Explorer is a Flutter app for discovering meals, reading full recipes and
saving your favorites. Recipes come from the free [TheMealDB API](https://www.themealdb.com/api.php),
plus a bundled Nepali cuisine collection that works without internet.

- **Flutter:** 3.50.1 (stable) · **Dart:** 3.13+
- **Platform tested:** Android emulator (Pixel 10 Pro XL)
- **Author:** Krishna Mahato (ID: 2024891176)

## Screenshots

| Home | Category | Recipe details |
|:---:|:---:|:---:|
| <img src="screenshots/home.png" width="220" alt="Home screen"> | <img src="screenshots/category.png" width="220" alt="Chicken category"> | <img src="screenshots/details.png" width="220" alt="Recipe details"> |

| Search | Favorites | About | No internet |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/search.png" width="200" alt="Search results"> | <img src="screenshots/favorites.png" width="200" alt="Favorites"> | <img src="screenshots/about.png" width="200" alt="About screen"> | <img src="screenshots/offline.png" width="200" alt="Offline error with Retry"> |

## Features

1. **Browse categories:** every TheMealDB category is shown in a 3-column grid, plus a custom Nepali cuisine category.
2. **Meal lists:** tap a category to see its meals, with pull to refresh.
3. **Search:** find meals by name.
4. **Recipe details:** photo, category, cuisine, ingredients with measures, and step-by-step instructions.
5. **Favorites:** tap the heart to save or remove a recipe. Favorites are stored on the device with `shared_preferences` and stay after the app restarts.
6. **Navigation:** Home, Search and Favorites tabs in a bottom navigation bar.
7. **About screen:** open it from the person icon on the Home screen.

**Loading and errors:** every network screen shows a loading indicator. If there is no internet,
the app shows a readable message and a **Retry** button instead of crashing. Empty searches
and an empty favorites list show their own messages.

**Theme:** a custom soft gray and forest green Material 3 theme (`lib/theme/app_colors.dart`).

## How to run

Requirements: Flutter 3.50+ and an Android emulator or device.

```sh
git clone https://github.com/Krishna98096/Recipe_explorer.git
cd Recipe_explorer
flutter pub get
flutter run
```

An internet connection is needed for TheMealDB categories, search and recipe details.
The featured recipes and the Nepali cuisine collection are bundled in `assets/images/`.

## Tests

```sh
flutter analyze
flutter test
```

The tests cover JSON parsing, saving and reloading favorites, the error view's Retry button,
the bundled recipes and their images, and the category card.

## Project structure

```
lib/
  main.dart                 App entry point
  app.dart                  MaterialApp and theme
  models/                   Meal, Ingredient and Category
  services/
    meal_api.dart           TheMealDB HTTP client
    favorites_store.dart    Saves favorites with shared_preferences
    featured_recipes.dart   Bundled featured and Nepali recipes
  screens/                  Home, category list, search, details, favorites, About
  widgets/                  Meal card, category card, loading/error/empty views
  theme/app_colors.dart     App color palette
assets/images/              Bundled recipe photos
screenshots/                README screenshots
test/                       Unit and widget tests
```

## Packages

- [`http`](https://pub.dev/packages/http): calls TheMealDB API
- [`shared_preferences`](https://pub.dev/packages/shared_preferences): stores favorites on the device
- [`material_ui`](https://pub.dev/packages/material_ui): Material widgets

## API

Data comes from [TheMealDB](https://www.themealdb.com/) using the free test key `1`:

- `categories.php`: all categories
- `filter.php?c=<category>`: meals in a category
- `search.php?s=<name>`: search by name
- `lookup.php?i=<id>`: full recipe details
