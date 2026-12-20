import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_model.dart';

class DetailData extends StatelessWidget {
  final Meal meal;

  const DetailData({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF4D5A9),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFF80B088),
          width: 3,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Instructions',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302A21),
            ),
          ),
          const Divider(
            color: Color(0xFF80B088),
            thickness: 2,
          ),
          const SizedBox(height: 16),
          Text(
            meal.instructions,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF302A21),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Ingredients',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302A21),
            ),
          ),
          const Divider(
            color: Color(0xFF80B088),
            thickness: 2,
          ),
          const SizedBox(height: 16),
          for (var ingredient in meal.ingredients)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                ingredient,
                style: const TextStyle(
                  fontSize: 18,
                  color: Color(0xFF302A21),
                ),
              ),
            ),
          const SizedBox(height: 24),
          if (meal.youtube != '')
            Center(
              child: TextButton(
                onPressed: () async {
                  await launchUrl(Uri.parse(meal.youtube));
                },
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFEE8252),
                  foregroundColor: const Color(0xFF302A21),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  'Watch on YouTube',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}