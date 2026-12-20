import 'package:material_ui/material_ui.dart';

import '../models/category_model.dart';

class CategoryCard extends StatelessWidget {
  final Category category;

  const CategoryCard({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          "/meals",
          arguments: category,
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
          child: Row(
            children: [
              Image.network(
                category.img,
                width: 100,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF302A21),
                      ),
                    ),
                    const Divider(
                      color: Color(0xFF80B088),
                    ),
                    Text(
                      category.description,
                      maxLines: 3,
                      overflow: TextOverflow.clip,
                      style: const TextStyle(
                        color: Color(0xFF302A21),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}