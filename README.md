# Recipe App (Flutter)

A Flutter recipe app built as an academic project. It has a sign-up and login flow, a home screen with a time-aware greeting and local weather, recipe browsing and search, a favourites list, a recipe detail view with nutrition totals, and a form for writing a new recipe.

## Features

- **Sign up and login**: the account and login screens store the username (and, at sign-up, the first and last name) on the device with `shared_preferences`. There is no backend and no password check.
- **Browse recipes**: the home screen shows recipe carousels by category (breakfast, lunch, dinner). The recipes come from built-in sample data in `lib/models/mock_recipes.dart`.
- **Search**: filter recipes by text and category.
- **Favourites**: like a recipe from its detail page; liked recipe ids are saved on the device and listed on the liked page.
- **Recipe details**: ingredients, instructions, and calories, protein, carbohydrates and fat computed from the per-100 g values of each ingredient.
- **Create a recipe form**: title, ingredients with amounts and instructions can be entered, but the "Save Recipe" button does not save anything yet and the image upload is a placeholder.
- **Local weather**: the greeting widget uses the device location and the OpenWeather API (current weather endpoint) to show a weather icon.

## Tech stack

- Flutter, Dart SDK `^3.5.4`
- `geolocator`, `http`, `flutter_dotenv`, `shared_preferences`, `google_fonts`, `image_picker`, `flutter_svg`, `font_awesome_flutter`, `intl`, `logger`
- Platform folders for Android, iOS, web, Windows, Linux and macOS

## Project layout

```text
lib/
  main.dart      app entry point and routes
  pages/         start, login, create account, home, search, liked, recipe view, create recipe, user
  widgets/       reusable UI components, including the weather widget
  models/        recipe and ingredient models and sample data
  utils/         nutrition calculations
assets/          images and SVG icons
test/            default Flutter widget test
```

## Setup

1. Install Flutter (a version that supports Dart `^3.5.4`).
2. Get a free API key from OpenWeather.
3. Create a `.env` file in the project root. It is listed as an asset in `pubspec.yaml` and is ignored by git, so the app will not build without it:

   ```text
   OPEN_WEATHER_API_KEY=<your OpenWeather API key>
   ```

4. Install dependencies and run:

   ```bash
   flutter pub get
   flutter run
   ```

Location permission is requested at runtime. If it is denied or the key is missing, the weather widget shows an error message and the rest of the app still works.

## Authors

- Gil Silva
