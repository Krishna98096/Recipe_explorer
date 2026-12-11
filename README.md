# Recipe Explorer

**Flutter:** 3.50.1

A Flutter recipe app using [TheMealDB](https://www.themealdb.com/api.php).

## Features

- Browse all meal categories and their recipes.
- See three featured recipes on the home page and browse Nepali cuisine.
- Display a custom momo illustration for the Nepali cuisine and recipe cards.
- Search meals by name.
- View recipe images, category, area, ingredients, measures, and instructions.
- Save and remove favorites; they persist on the device.
- Home, Search, and Favorites bottom navigation.
- Loading, retry, and empty-result states.
- About screen describing the app.
- Pull to refresh categories and meal lists.

## Run locally

```sh
flutter pub get
flutter run
```

An internet connection is required to load categories, meals, and recipe details.
Favorites are stored locally with `shared_preferences`.
