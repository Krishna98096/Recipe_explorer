import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../theme/app_colors.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({required this.category, required this.onTap, super.key});

  final Category category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: category.thumbnail.isEmpty
                  ? const ColoredBox(
                      color: Color(0xFFE9EDE5),
                      child: Icon(
                        Icons.restaurant_menu_rounded,
                        color: AppColors.green,
                        size: 42,
                      ),
                    )
                  : category.thumbnail.startsWith('assets/')
                  ? Image.asset(
                      category.thumbnail,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: Color(0xFFE9EDE5),
                        child: Icon(
                          Icons.restaurant_menu_rounded,
                          color: AppColors.green,
                          size: 42,
                        ),
                      ),
                    )
                  : Image.network(
                      category.thumbnail,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: Color(0xFFE9EDE5),
                        child: Icon(
                          Icons.restaurant_menu_rounded,
                          color: AppColors.green,
                          size: 42,
                        ),
                      ),
                    ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  category.name,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
