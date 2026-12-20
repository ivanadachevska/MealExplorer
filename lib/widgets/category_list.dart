import 'package:material_ui/material_ui.dart';
import 'package:lab2_231077/widgets/category_card.dart';

import '../models/category_model.dart';

class CategoryList extends StatefulWidget {
  final List<Category> categories;

  const CategoryList({super.key, required this.categories});

  @override
  State<StatefulWidget> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: widget.categories.length,
      physics: BouncingScrollPhysics(),
      itemBuilder: (context, index) {
        return CategoryCard(category: widget.categories[index]);
      },
    );
  }
}