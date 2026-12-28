import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../theme/app_colors.dart';
import '../widgets/async_state_view.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({
    required this.meals,
    required this.isLoading,
    required this.error,
    required this.onRetry,
    required this.onMealTap,
    super.key,
  });

  final List<Meal> meals;
  final bool isLoading;
  final String? error;
  final VoidCallback onRetry;
  final ValueChanged<Meal> onMealTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.green),
            )
          : error != null
          ? LoadErrorView(message: error!, onRetry: onRetry)
          : meals.isEmpty
          ? const EmptyStateView(
              title: 'No favorites yet',
              message: 'Tap the heart on a recipe to save it here.',
              icon: Icons.favorite_border_rounded,
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: meals.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final meal = meals[index];
                return MealCard(
                  meal: meal,
                  isFavorite: true,
                  onTap: () => onMealTap(meal),
                );
              },
            ),
    );
  }
}
