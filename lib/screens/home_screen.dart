import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/featured_recipes.dart';
import '../services/meal_api.dart';
import '../theme/app_colors.dart';
import '../widgets/async_state_view.dart';
import '../widgets/category_card.dart';
import '../widgets/meal_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.onCategoryTap,
    required this.onMealTap,
    required this.isFavorite,
    required this.onAboutTap,
    super.key,
  });

  final ValueChanged<Category> onCategoryTap;
  final ValueChanged<Meal> onMealTap;
  final bool Function(Meal) isFavorite;
  final VoidCallback onAboutTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Category> _categories = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final categories = await MealApi.categories();
      if (!mounted) return;
      setState(() {
        _categories = [
          ...categories.where(
            (category) => category.id != nepaliCuisineCategory.id,
          ),
          nepaliCuisineCategory,
        ];
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = _readableError(error);
      });
    }
  }

  String _readableError(Object error) {
    if (error is FormatException) return error.message;
    return 'Could not load recipe categories. Check your connection and try again.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Recipe Explorer',
          style: TextStyle(color: AppColors.green, fontWeight: FontWeight.w700),
        ),
        actions: [
          IconButton(
            onPressed: widget.onAboutTap,
            tooltip: 'About',
            icon: const Icon(Icons.person_outline_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadCategories,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const Text(
              'Good food, one recipe away',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 22),
            const _SectionHeading(title: 'Featured recipes'),
            const SizedBox(height: 12),
            ...featuredRecipes.map(
              (meal) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: MealCard(
                  meal: meal,
                  isFavorite: widget.isFavorite(meal),
                  onTap: () => widget.onMealTap(meal),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const _SectionHeading(title: 'Explore cuisines'),
            const SizedBox(height: 12),
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Center(
                  child: CircularProgressIndicator(color: AppColors.green),
                ),
              )
            else if (_error != null)
              LoadErrorView(message: _error!, onRetry: _loadCategories)
            else if (_categories.isEmpty)
              const EmptyStateView(
                title: 'No categories available',
                message: 'Please try again in a moment.',
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  return CategoryCard(
                    category: category,
                    onTap: () => widget.onCategoryTap(category),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.ink,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}
