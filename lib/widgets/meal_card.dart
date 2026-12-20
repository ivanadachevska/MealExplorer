import 'package:material_ui/material_ui.dart';

import '../models/meal_model.dart';

class MealCard extends StatelessWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          "/details",
          arguments: meal,
        );
      },
      child: Card(
        color: const Color(0xFFF4D5A9),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            color: Color(0xFF80B088),
            width: 3,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    meal.img,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const Divider(
                color: Color(0xFF80B088),
              ),
              Text(
                meal.name,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.clip,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302A21),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}