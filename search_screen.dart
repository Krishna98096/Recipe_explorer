import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../theme/app_colors.dart';
import '../widgets/async_state_view.dart';
import '../widgets/meal_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    required this.onMealTap,
    required this.isFavorite,
    super.key,
  });

  final ValueChanged<Meal> onMealTap;
  final bool Function(Meal) isFavorite;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  List<Meal> _meals = [];
  bool _isLoading = false;
  String? _error;
  String _submittedQuery = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search([String? value]) async {
    final query = (value ?? _controller.text).trim();

    if (query.isEmpty) {
      setState(() {
        _meals = [];
        _submittedQuery = '';
        _error = null;
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _submittedQuery = query;
      _isLoading = true;
      _error = null;
    });

    try {
      final meals = await MealApi.search(query);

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
            : 'Could not search recipes. Check your connection and try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search recipes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              controller: _controller,

              // Color of the text you type
              style: const TextStyle(
                color: Colors.red,
                fontSize: 16,
              ),

              cursorColor: Colors.red,

              textInputAction: TextInputAction.search,
              onSubmitted: _search,

              decoration: InputDecoration(
                hintText: 'Enter a meal name',

                // Placeholder text color
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),

                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: Colors.black,
                ),

                suffixIcon: IconButton(
                  tooltip: 'Search',
                  onPressed: _isLoading ? null : _search,
                  icon: const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.black,
                  ),
                ),

                filled: true,
                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.green),
                  )
                : _error != null
                ? LoadErrorView(
                    message: _error!,
                    onRetry: () => _search(_submittedQuery),
                  )
                : _submittedQuery.isEmpty
                ? const EmptyStateView(
                    title: 'Find a recipe',
                    message: 'Search by meal name to see matching recipes.',
                    icon: Icons.search_rounded,
                  )
                : _meals.isEmpty
                ? EmptyStateView(
                    title: 'No recipes found',
                    message:
                        'No meals matched "$_submittedQuery". Try another name.',
                  )
                : ListView.separated(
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
        ],
      ),
    );
  }
}
