import 'package:material_ui/material_ui.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/detail_image.dart';
import '../widgets/detail_title.dart';
import '../widgets/detail_data.dart';

class DetailsPage extends StatefulWidget {
  final Meal meal;
  final bool isRandom;

  const DetailsPage({
    super.key,
    required this.meal,
    this.isRandom = false,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late Meal _meal;
  bool _isLoading = true;

  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadMealDetails();
  }

  void _loadMealDetails() async {
    final meal = await _apiService.loadMealDetails(widget.meal.id);

    setState(() {
      if (meal != null) {
        _meal = meal;
      } else {
        _meal = widget.meal;
      }

      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9E58B),
        title: Text(
          widget.isRandom ? 'Random Recipe' : 'Recipe Details',
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  DetailImage(image: _meal.img),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: DetailTitle(name: _meal.name),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: DetailData(meal: _meal),
                  ),
                ],
              ),
            ),
    );
  }
}