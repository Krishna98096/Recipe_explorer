import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/favorites_store.dart';
import 'about_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'meal_detail_page.dart';
import 'meal_list_screen.dart';
import 'search_screen.dart';

class RecipeHomePage extends StatefulWidget {
  const RecipeHomePage({super.key});

  @override
  State<RecipeHomePage> createState() => _RecipeHomePageState();
}

class _RecipeHomePageState extends State<RecipeHomePage> {
  List<Meal> _favorites = [];
  bool _isLoadingFavorites = true;
  String? _favoritesError;
  int _selectedTab = 0;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() {
      _isLoadingFavorites = true;
      _favoritesError = null;
    });
    try {
      final favorites = await FavoritesStore.load();
      if (!mounted) return;
      setState(() {
        _favorites = favorites;
        _isLoadingFavorites = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingFavorites = false;
        _favoritesError =
            'Saved recipes could not be loaded. Please try again.';
      });
    }
  }

  bool _isFavorite(Meal meal) =>
      _favorites.any((favorite) => favorite.id == meal.id);

  Future<void> _toggleFavorite(Meal meal, bool shouldSave) async {
    final updated = List<Meal>.from(_favorites)
      ..removeWhere((favorite) => favorite.id == meal.id);
    if (shouldSave) updated.insert(0, meal);

    await FavoritesStore.save(updated);
    if (!mounted) return;
    setState(() {
      _favorites = updated;
      _favoritesError = null;
    });
  }

  Future<void> _openMeal(Meal meal) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => MealDetailPage(
          meal: meal,
          isFavorite: _isFavorite(meal),
          onFavoriteChanged: _toggleFavorite,
        ),
      ),
    );
  }

  Future<void> _openCategory(Category category) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => MealListScreen(
          category: category,
          onMealTap: _openMeal,
          isFavorite: _isFavorite,
        ),
      ),
    );
  }

  Future<void> _openAbout() async {
    await Navigator.of(context)
        .push<void>(MaterialPageRoute(builder: (_) => const AboutScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedTab,
        children: [
          HomeScreen(
            onCategoryTap: _openCategory,
            onMealTap: _openMeal,
            isFavorite: _isFavorite,
            onAboutTap: _openAbout,
          ),
          SearchScreen(onMealTap: _openMeal, isFavorite: _isFavorite),
          FavoritesScreen(
            meals: _favorites,
            isLoading: _isLoadingFavorites,
            error: _favoritesError,
            onRetry: _loadFavorites,
            onMealTap: _openMeal,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTab,
        onDestinationSelected: (index) {
          FocusScope.of(context).unfocus();
          setState(() => _selectedTab = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            selectedIcon: Icon(Icons.manage_search_rounded),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
