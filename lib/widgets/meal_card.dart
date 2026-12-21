import 'package:material_ui/material_ui.dart';

import '../models/meal_model.dart';
import '../services/favorites_service.dart';

class MealCard extends StatefulWidget {
  final Meal meal;
  final VoidCallback? onFavoriteChanged;

  const MealCard({
    super.key,
    required this.meal,
    this.onFavoriteChanged,
  });

  @override
  State<MealCard> createState() => _MealCardState();
}

class _MealCardState extends State<MealCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          "/details",
          arguments: widget.meal,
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
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        widget.meal.img,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(
                        onPressed: () {
                          FavoritesService.toggleFavorite(widget.meal);
                          setState(() {});
                          widget.onFavoriteChanged?.call();
                        },
                        icon: Icon(
                          FavoritesService.isFavorite(widget.meal)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(
                color: Color(0xFF80B088),
              ),
              Text(
                widget.meal.name,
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