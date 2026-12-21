
# MealExplorer

MealExplorer is a Flutter mobile application for browsing food categories, discovering meals and exploring recipes using TheMealDB API.

Developed as part of Laboratory Exercise 2 for the Mobile Information Systems course at FINKI.

## Features

- Browse food categories with images and descriptions.
- Search categories by name.
- Explore meals within a selected category.
- Search meals by name within a category.
- View preparation instructions and ingredients with measurements.
- Watch recipe videos on YouTube when available.
- Discover a randomly selected recipe.

## Screenshots

### Food Categories

Browse available food categories or search for a specific category by name.

| Home Screen | Category Search |
| :---: | :---: |
| <img src="screenshots/home_categories.png" width="250"> | <img src="screenshots/Category%20Search.png" width="250"> |

### Meals

Explore meals from the selected category in a grid layout and search for specific dishes.

| Meals Grid | Meal Search |
| :---: | :---: |
| <img src="screenshots/Meals%20Grid.png" width="250"> | <img src="screenshots/Meal%20Search.png" width="250"> |

### Recipe Details

View recipe images, preparation instructions, ingredients, measurements and available YouTube videos.

| Recipe Details | Ingredients and YouTube |
| :---: | :---: |
| <img src="screenshots/Recipe%20Details.png" width="250"> | <img src="screenshots/Ingredients.png" width="250"> |

### YouTube Video

Watch the recipe preparation video directly on YouTube.

<p align="center">
  <img src="screenshots/youtube.png" width="250">
</p>

### Random Recipe

Discover a new recipe by selecting the Random Recipe button on the home screen.

<p align="center">
  <img src="screenshots/Random%20Recipe.png" width="250">
</p>

## Technologies

- Flutter
- Dart
- TheMealDB API
- HTTP
- URL Launcher

## Project Structure

```text
lib/
├── models/
│   ├── category_model.dart
│   └── meal_model.dart
├── screens/
│   ├── home.dart
│   ├── meals.dart
│   └── details.dart
├── services/
│   └── api_service.dart
├── widgets/
│   ├── category_card.dart
│   ├── category_list.dart
│   ├── meal_card.dart
│   ├── meal_grid.dart
│   ├── detail_image.dart
│   ├── detail_title.dart
│   └── detail_data.dart
└── main.dart
```

## Running the Application

Install the required dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## API

All food categories, recipes and images are provided by [TheMealDB](https://www.themealdb.com/).
