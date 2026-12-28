import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../theme/app_colors.dart';
import '../widgets/meal_card.dart';

class MealDetailPage extends StatefulWidget {
  const MealDetailPage({
    required this.meal,
    required this.isFavorite,
    required this.onFavoriteChanged,
    super.key,
  });

  final Meal meal;
  final bool isFavorite;
  final Future<void> Function(Meal meal, bool shouldSave) onFavoriteChanged;

  @override
  State<MealDetailPage> createState() => _MealDetailPageState();
}

class _MealDetailPageState extends State<MealDetailPage> {
  late Meal _meal = widget.meal;
  late bool _isFavorite = widget.isFavorite;
  bool _isLoading = true;
  bool _isSavingFavorite = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    if (_meal.ingredients.isNotEmpty && _meal.instructions.trim().isNotEmpty) {
      setState(() => _isLoading = false);
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final details = await MealApi.details(widget.meal.id);
      if (!mounted) return;
      setState(() {
        _meal = details;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        final hasSavedDetails =
            _meal.ingredients.isNotEmpty ||
            _meal.instructions.trim().isNotEmpty;
        _error = hasSavedDetails
            ? null
            : error is TimeoutException || error is http.ClientException
            ? 'Could not connect. Check your internet connection and try again.'
            : 'Recipe details could not be loaded. Please try again.';
      });
    }
  }

  Future<void> _toggleFavorite() async {
    if (_isSavingFavorite) return;
    setState(() => _isSavingFavorite = true);
    try {
      await widget.onFavoriteChanged(_meal, !_isFavorite);
      if (!mounted) return;
      setState(() {
        _isFavorite = !_isFavorite;
        _isSavingFavorite = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isFavorite
                ? 'Saved to your collection'
                : 'Removed from saved recipes',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _isSavingFavorite = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_favoriteError(error)),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  String _favoriteError(Object error) => error is Exception
      ? error.toString().replaceFirst('Exception: ', '')
      : 'Could not update saved recipes. Please try again.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 310,
            pinned: true,
            backgroundColor: AppColors.paper,
            leading: Padding(
              padding: const EdgeInsets.all(7),
              child: IconButton.filledTonal(
                tooltip: 'Back',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white.withValues(alpha: 0.94),
                  foregroundColor: AppColors.ink,
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: IconButton.filledTonal(
                  tooltip: _isFavorite
                      ? 'Remove from favorites'
                      : 'Add to favorites',
                  onPressed: _isSavingFavorite ? null : _toggleFavorite,
                  icon: _isSavingFavorite
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(
                          _isFavorite ? Icons.favorite : Icons.favorite_border,
                        ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.94),
                    foregroundColor: _isFavorite
                        ? Colors.redAccent
                        : AppColors.green,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: MealImage(url: _meal.thumbnail),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 36),
              child: _buildDetails(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (_meal.category.isNotEmpty || _meal.area.isNotEmpty)
          Wrap(
            spacing: 8,
            children: [
              if (_meal.category.isNotEmpty)
                _MetaPill(label: _meal.category, icon: Icons.local_dining),
              if (_meal.area.isNotEmpty)
                _MetaPill(label: _meal.area, icon: Icons.public),
            ],
          ),
        const SizedBox(height: 12),
        Text(
          _meal.name,
          style: const TextStyle(
            color: AppColors.ink,
            fontSize: 29,
            height: 1.13,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 23),
        if (_isLoading)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: CircularProgressIndicator(color: AppColors.green),
            ),
          )
        else if (_error != null)
          Center(
            child: Column(
              children: [
                Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.muted),
                ),
                TextButton.icon(
                  onPressed: _loadDetails,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Retry'),
                ),
              ],
            ),
          )
        else ...[
          _sectionTitle('Ingredients', '${_meal.ingredients.length} items'),
          const SizedBox(height: 12),
          if (_meal.ingredients.isEmpty)
            const Text(
              'No ingredient list is available for this recipe.',
              style: TextStyle(color: AppColors.muted, height: 1.5),
            )
          else
            ..._meal.ingredients.map(_ingredientRow),
          const SizedBox(height: 25),
          _sectionTitle('Method', null),
          const SizedBox(height: 12),
          if (_meal.instructions.trim().isEmpty)
            const Text(
              'No cooking instructions are available for this recipe.',
              style: TextStyle(color: AppColors.muted, height: 1.5),
            )
          else
            Text(
              _meal.instructions.trim(),
              style: const TextStyle(
                color: Color(0xFF555C54),
                fontSize: 15,
                height: 1.7,
              ),
            ),
        ],
      ],
    );
  }

  Widget _sectionTitle(String title, String? trailing) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (trailing != null)
          Text(
            trailing,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
      ],
    );
  }

  Widget _ingredientRow(Ingredient ingredient) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6),
            child: Icon(Icons.circle, size: 7, color: AppColors.green),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              ingredient.name,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (ingredient.measure.isNotEmpty)
            Text(
              ingredient.measure,
              style: const TextStyle(color: AppColors.muted, fontSize: 13),
            ),
        ],
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 15, color: AppColors.green),
      label: Text(label),
      backgroundColor: const Color(0xFFE8EDE5),
      side: BorderSide.none,
      labelStyle: const TextStyle(
        color: AppColors.green,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 5),
    );
  }
}
