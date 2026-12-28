import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../theme/app_colors.dart';
import '../widgets/async_state_view.dart';
import '../widgets/meal_card.dart';

class MealListScreen extends StatefulWidget {
  const MealListScreen({
    required this.category,
    required this.onMealTap,
    required this.isFavorite,
    super.key,
  });

  final Category category;
  final ValueChanged<Meal> onMealTap;
  final bool Function(Meal) isFavorite;

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  List<Meal> _meals = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final meals = await MealApi.byCategory(widget.category.name);
      if (!mounted) return;
      setState(() {
        _meals = meals;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = error is FormatException
            ? error.message
            : 'Could not load ${widget.category.name} recipes. Check your connection.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.green),
            )
          : _error != null
          ? LoadErrorView(message: _error!, onRetry: _loadMeals)
          : _meals.isEmpty
          ? const EmptyStateView(
              title: 'No recipes found',
              message: 'There are no meals in this category right now.',
            )
          : RefreshIndicator(
              onRefresh: _loadMeals,
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _meals.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final meal = _meals[index];
                  return MealCard(
                    meal: meal,
                    isFavorite: widget.isFavorite(meal),
                    onTap: () => widget.onMealTap(meal),
                  );
                },
              ),
            ),
    );
  }
}
