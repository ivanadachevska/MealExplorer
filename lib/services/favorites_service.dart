import '../models/meal_model.dart';

class FavoritesService {
  static final List<Meal> favorites = [];

  static bool isFavorite(Meal meal) {
    return favorites.any((m) => m.id == meal.id);
  }

  static void addFavorite(Meal meal) {
    if (!isFavorite(meal)) {
      favorites.add(meal);
    }
  }

  static void removeFavorite(Meal meal) {
    favorites.removeWhere((m) => m.id == meal.id);
  }

  static void toggleFavorite(Meal meal) {
    if (isFavorite(meal)) {
      removeFavorite(meal);
    } else {
      addFavorite(meal);
    }
  }
}