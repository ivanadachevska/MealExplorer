import 'package:material_ui/material_ui.dart';
import 'package:lab2_231077/screens/details.dart';
import 'package:lab2_231077/screens/home.dart';
import 'package:lab2_231077/screens/meals.dart';
import 'package:lab2_231077/screens/favorites.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'models/category_model.dart';
import 'models/meal_model.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService.initialize();

  await NotificationService.scheduleDailyNotification();

  runApp(
  const MyApp()
  );
}

class MyApp extends StatelessWidget {
  const MyApp(
  {super.key}
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF80B088),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFAF3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF9E58B),
          foregroundColor: Color(0xFF302A21),
        ),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const MyHomePage(title: 'Recipe App'),
        "/meals": (context) {
          final category =
              ModalRoute.of(context)!.settings.arguments as Category;

          return MealsPage(category: category);
        },
        "/details": (context) {
          final meal =
              ModalRoute.of(context)!.settings.arguments as Meal;

          return DetailsPage(meal: meal);
        },
        "/random": (context) {
          final meal =
              ModalRoute.of(context)!.settings.arguments as Meal;

          return DetailsPage(meal: meal, isRandom: true);
        },
        "/favorites": (context) => FavoritesPage(),
      },
    );
  }
}