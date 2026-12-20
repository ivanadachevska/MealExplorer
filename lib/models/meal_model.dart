class Meal {
  String id;
  String name;
  String img;
  String category;
  String instructions;
  String youtube;
  List<String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.img,
    required this.category,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  Meal.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        img = data['strMealThumb'],
        category = data['strCategory'] ?? '',
        instructions = data['strInstructions'] ?? '',
        youtube = data['strYoutube'] ?? '',
        ingredients = [] {
    for (int i = 1; i <= 20; i++) {
      final ingredient = data['strIngredient$i'];
      final measure = data['strMeasure$i'];

      if (ingredient != null && ingredient != '') {
        if (measure != null && measure != '') {
          ingredients.add(measure + ' ' + ingredient);
        } else {
          ingredients.add(ingredient);
        }
      }
    }
  }
}