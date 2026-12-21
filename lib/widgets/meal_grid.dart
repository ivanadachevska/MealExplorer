import 'package:material_ui/material_ui.dart';
import 'package:lab2_231077/widgets/meal_card.dart';

import '../models/meal_model.dart';

class MealGrid extends StatefulWidget {
  final List<Meal> meals;
  final VoidCallback? onFavoriteChanged;

  const MealGrid({
    super.key,
    required this.meals,
    this.onFavoriteChanged,
  });

  @override
  State<StatefulWidget> createState() => _MealGridState();
}

class _MealGridState extends State<MealGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 4,
        crossAxisSpacing: 4,
        childAspectRatio: 200 / 244,
      ),
      itemCount: widget.meals.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return MealCard(
          key: ValueKey(widget.meals[index].id),
          meal: widget.meals[index],
          onFavoriteChanged: widget.onFavoriteChanged,
        );
      },
    );
  }
}