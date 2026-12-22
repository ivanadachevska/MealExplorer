#  MealExplorer

Discover something delicious today!

MealExplorer is a Flutter app for exploring food categories, finding recipes, saving favorite meals and discovering new dishes through TheMealDB API.

Built for the Mobile Information Systems course at FINKI — Lab 2 & Lab 3.

## What can you do?

- Browse food categories and search for meals.
- Explore recipes, ingredients and cooking instructions.
- Watch recipe videos on YouTube.
- Discover a random recipe when you don't know what to cook.
- Add and remove favorite meals.
- Get a daily reminder to discover something new.

## A look inside the app

### Explore & Search

| Food Categories | Category Search |
| :---: | :---: |
| <img src="screenshots/home_categories.png" width="230"> | <img src="screenshots/Category%20Search.png" width="230"> |

| Meals | Meal Search |
| :---: | :---: |
| <img src="screenshots/Meals%20Grid.png" width="230"> | <img src="screenshots/Meal%20Search.png" width="230"> |

### From ingredients to your plate

Everything you need to prepare a meal, including ingredients, measurements, instructions and video recipes.

| Recipe Details | Ingredients | YouTube |
| :---: | :---: | :---: |
| <img src="screenshots/Recipe%20Details.png" width="230"> | <img src="screenshots/Ingredients.png" width="230"> | <img src="screenshots/youtube.png" width="230"> |

### Something random

Not sure what to cook? Tap the Random Recipe button on the Home screen and let MealExplorer pick a recipe for you.

| Home Screen | Random Recipe |
| :---: | :---: |
| <img src="screenshots/home_categories.png" width="230"> | <img src="screenshots/Random%20Recipe.png" width="230"> |

### Your favorites 

Tap the heart on any meal to add it to your favorites. All your selected meals are available on the Favorites screen, where you can also remove them.

| Empty Favorites | Add a Favorite |
| :---: | :---: |
| <img src="screenshots/lab3_screenshots/empty_favourites.png" width="230"> | <img src="screenshots/lab3_screenshots/add%20favourites.png" width="230"> |

| My Favorites | Remove a Favorite |
| :---: | :---: |
| <img src="screenshots/lab3_screenshots/favourite%20meals.png" width="230"> | <img src="screenshots/lab3_screenshots/remove%20favourite.png" width="230"> |

### A little daily inspiration

MealExplorer sends a daily local notification reminding you to open the app and discover a random recipe.

| Daily Reminder | Notification Panel |
| :---: | :---: |
| <img src="screenshots/lab3_screenshots/daily%20notification.png" width="230"> | <img src="screenshots/lab3_screenshots/notification%20panel.png" width="230"> |

## Built with

| Technology | Purpose |
| --- | --- |
| Flutter & Dart | Mobile application |
| TheMealDB API | Categories, meals and recipes |
| HTTP | API requests |
| URL Launcher | YouTube recipe videos |
| Firebase Core | Firebase integration |
| Firebase Messaging | Messaging configuration and permissions |
| Flutter Local Notifications | Daily reminders |
| Timezone | Notification scheduling |

## Project structure

```text
lib/
├── models/
│   ├── category_model.dart
│   └── meal_model.dart
├── screens/
│   ├── home.dart
│   ├── meals.dart
│   ├── details.dart
│   └── favorites.dart
├── services/
│   ├── api_service.dart
│   ├── favorites_service.dart
│   └── notification_service.dart
├── widgets/
│   ├── category_card.dart
│   ├── category_list.dart
│   ├── meal_card.dart
│   ├── meal_grid.dart
│   ├── detail_image.dart
│   ├── detail_title.dart
│   └── detail_data.dart
└── main.dart


---

Mobile Information Systems · FINKI
