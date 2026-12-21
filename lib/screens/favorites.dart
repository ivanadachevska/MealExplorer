import 'package:material_ui/material_ui.dart';

import '../services/favorites_service.dart';
import '../widgets/meal_grid.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage(
  {super.key}
  );

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9E58B),
        title: const Text('Favorite Meals'),
      ),
      body: FavoritesService.favorites.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No favorite meals yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: MealGrid(
                meals: FavoritesService.favorites,
                onFavoriteChanged: () {
                  setState(() {});
                },
              ),
            ),
    );
  }
}