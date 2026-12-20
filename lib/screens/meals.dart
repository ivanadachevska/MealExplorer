import 'package:material_ui/material_ui.dart';

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/meal_grid.dart';

class MealsPage extends StatefulWidget {
  final Category category;

  const MealsPage({super.key, required this.category});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  late final List<Meal> _meals;
  List<Meal> _filteredMeals = [];
  bool _isLoading = true;
  bool _isSearching = false;
  String _searchQuery = '';

  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadMealList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9E58B),
        title: Text(widget.category.name),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search meals by name...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFFEE8252),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFEE8252),
                          width: 2,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: const BorderSide(
                          color: Color(0xFFEE8252),
                          width: 2.5,
                        ),
                      ),
                    ),
                    onChanged: (value) {
                      _searchMealByName(value);
                    },
                  ),
                ),
                Expanded(
                  child: _isSearching
                      ? const Center(child: CircularProgressIndicator())
                      : _filteredMeals.isEmpty
                          ? Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                    Icons.search_off,
                                    size: 64,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(height: 16),
                                  const Text(
                                    'No meals found',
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
                              child: MealGrid(meals: _filteredMeals),
                            ),
                ),
              ],
            ),
    );
  }

  void _loadMealList() async {
    final mealList =
        await _apiService.loadMealList(widget.category.name);

    setState(() {
      _meals = mealList;
      _filteredMeals = mealList;
      _isLoading = false;
    });
  }

  Future<void> _searchMealByName(String name) async {
    setState(() {
      _searchQuery = name;
    });

    if (name.isEmpty) {
      setState(() {
        _filteredMeals = _meals;
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
    });

    final mealList = await _apiService.searchMealByName(
      name,
      widget.category.name,
    );

    if (_searchQuery == name) {
      setState(() {
        _isSearching = false;
        _filteredMeals = mealList;
      });
    }
  }
}