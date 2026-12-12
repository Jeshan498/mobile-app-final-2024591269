# Jeshan's Kitchen 🍳

A Recipe Explorer app built with Flutter for the **Mobile App Design (Flutter), 2026-2** final project.
Browse meals by category, search recipes, read the full recipe and save your favorites on the device.
Recipe data comes from [TheMealDB](https://www.themealdb.com).

| | |
|---|---|
| **Name** | Jeshan Koirala |
| **Student ID** | 2024591269 |
| **App name** | Jeshan's Kitchen |
| **Flutter version** | Flutter 3.50.2 • channel stable • https://github.com/flutter/flutter.git |

## Screenshots

| Home | Meal list | Search | Favorites |
|---|---|---|---|
| ![Home](screenshots/home.png) | ![Meal list](screenshots/meal_list.png) | ![Search](screenshots/search.png) | ![Favorites](screenshots/favorites.png) |

## Features

- **Home:** all meal categories in a grid (image + name)
- **Meal list:** meals in the selected category with thumbnails
- **Meal detail:** image, name, category, area, ingredients with measures, and instructions
- **Search:** find meals by name, with a clear message when nothing is found
- **Favorites:** heart button on the detail screen; favorites are saved with `shared_preferences` and stay after restarting the app
- **Bottom navigation bar:** Home, Search, Favorites
- **Loading and error states:** loading indicator, readable error message and Retry button (e.g. no internet)
- **About screen:** my name, student ID and photo

## Optional extensions implemented

- Random Meal button (shuffle icon on the Home screen)
- Dark mode switch (moon/sun icon on the Home screen)
- Pull-to-refresh on the Home and Meal list screens

## How to run

```bash
git clone https://github.com/<username>/mobile-app-final-<student ID>.git
cd mobile-app-final-<student ID>
flutter pub get
flutter run
```

Start an Android emulator (with internet access) before `flutter run`.

## Project structure

```
lib/
  main.dart                  App root, theme, dark mode
  models/
    category.dart            Category model + fromJson
    meal.dart                Meal model + fromJson (collects the 20 ingredient fields)
  services/
    meal_api.dart            All TheMealDB API calls (http)
    favorites_storage.dart   Saves favorites (shared_preferences)
  screens/
    main_screen.dart         Bottom navigation bar
    home_screen.dart         Category grid
    meal_list_screen.dart    Meals in a category
    meal_detail_screen.dart  Full recipe + favorite button
    search_screen.dart       Search by name
    favorites_screen.dart    Saved meals
    about_screen.dart        About me
  widgets/
    meal_card.dart           One meal row (thumbnail + name)
    error_view.dart          Error message + Retry button
  utils/
    app_info.dart            App name, my name and student ID
```

## Packages

- [`http`](https://pub.dev/packages/http) – API requests
- [`shared_preferences`](https://pub.dev/packages/shared_preferences) – saving favorites on the device
