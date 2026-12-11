import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/meal_api.dart';
import '../theme/app_colors.dart';
import '../widgets/async_state_view.dart';
import '../widgets/category_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.onCategoryTap,
    required this.onAboutTap,
    super.key,
  });

  final ValueChanged<Category> onCategoryTap;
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
        _categories = categories;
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
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.green),
            )
          : _error != null
          ? LoadErrorView(message: _error!, onRetry: _loadCategories)
          : _categories.isEmpty
          ? const EmptyStateView(
              title: 'No categories available',
              message: 'Please try again in a moment.',
            )
          : RefreshIndicator(
              onRefresh: _loadCategories,
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: _categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.88,
                ),
                itemBuilder: (context, index) {
                  final category = _categories[index];
                  return CategoryCard(
                    category: category,
                    onTap: () => widget.onCategoryTap(category),
                  );
                },
              ),
            ),
    );
  }
}
