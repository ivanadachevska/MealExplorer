import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/meal_model.dart';

class ApiService {
  Future<List<Category>> loadCategoryList() async {
    List<Category> categoryList = [];

    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      for (var item in data['categories']) {
        categoryList.add(Category.fromJson(item));
      }
    }

    return categoryList;
  }

  Future<List<Meal>> loadMealList(String category) async {
    List<Meal> mealList = [];

    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$category'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['meals'] != null) {
        for (var item in data['meals']) {
          mealList.add(Meal.fromJson(item));
        }
      }
    }

    return mealList;
  }

  Future<List<Meal>> searchMealByName(String name, String category) async {
    List<Meal> mealList = [];

    try {
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$name'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['meals'] != null) {
          for (var item in data['meals']) {
            if (item['strCategory'] == category) {
              mealList.add(Meal.fromJson(item));
            }
          }
        }
      }

      return mealList;
    } catch (e) {
      return mealList;
    }
  }

  Future<Meal?> loadMealDetails(String id) async {
    try {
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['meals'] != null) {
          return Meal.fromJson(data['meals'][0]);
        }
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  Future<Meal?> loadRandomMeal() async {
    try {
      final response = await http.get(
        Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['meals'] != null) {
          return Meal.fromJson(data['meals'][0]);
        }
      }

      return null;
    } catch (e) {
      return null;
    }
  }
}