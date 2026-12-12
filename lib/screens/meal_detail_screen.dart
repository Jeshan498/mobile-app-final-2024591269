import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/error_view.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final String mealName;

  const MealDetailScreen({
    super.key,
    required this.mealId,
    required this.mealName,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _api = MealApi();
  final FavoritesStorage _storage = FavoritesStorage();

  Meal? _meal;
  bool _isLoading = true;
  String? _errorMessage;
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    try {
      final meal = await _api.fetchMealDetails(widget.mealId);
      final isFavorite = await _storage.isFavorite(widget.mealId);
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _isFavorite = isFavorite;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = MealApi.errorMessage(error);
        _isLoading = false;
      });
    }
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    _loadMeal();
  }

  Future<void> _toggleFavorite() async {
    if (_meal == null) return;
    final nowFavorite = await _storage.toggleFavorite(_meal!);
    if (!mounted) return;
    setState(() => _isFavorite = nowFavorite);

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          nowFavorite ? 'Added to favorites' : 'Removed from favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_meal?.name ?? widget.mealName),
        actions: [
          IconButton(
            tooltip: _isFavorite ? 'Remove from favorites' : 'Add to favorites',
            onPressed: _meal == null ? null : _toggleFavorite,
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_errorMessage != null) {
      return ErrorView(message: _errorMessage!, onRetry: _retry);
    }

    final meal = _meal!;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      children: [
        Image.network(
          meal.thumbnail,
          height: 260,
          width: double.infinity,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const SizedBox(
            height: 260,
            child: Center(child: Icon(Icons.restaurant, size: 64)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.name,
                style: textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  if (meal.category != null)
                    Chip(
                      avatar: const Icon(Icons.category, size: 18),
                      label: Text(meal.category!),
                    ),
                  if (meal.area != null)
                    Chip(
                      avatar: const Icon(Icons.public, size: 18),
                      label: Text(meal.area!),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text('Ingredients', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              ...meal.ingredients.map(
                (item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Text('•  $item', style: textTheme.bodyLarge),
                ),
              ),
              const SizedBox(height: 16),
              Text('Instructions', style: textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                meal.instructions ?? 'No instructions available.',
                style: textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
