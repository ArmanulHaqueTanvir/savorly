import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/favorites_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/recipe_activity_controller.dart';
import '../models/meal.dart';
import '../widgets/food_image.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final favorites = Get.find<FavoritesController>();
  final activity = Get.find<RecipeActivityController>();
  final home = Get.find<HomeController>();
  final searchController = TextEditingController();
  String query = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Meal> _filtered(List<Meal> meals) {
    final cleanedQuery = query.trim().toLowerCase();
    if (cleanedQuery.isEmpty) return meals;
    return meals
        .where((meal) => meal.name.toLowerCase().contains(cleanedQuery))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Obx(() {
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 15),
                child: Text(
                  'Favorites',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF202422),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) => setState(() => query = value),
                  decoration: const InputDecoration(
                    hintText: 'Search favorite recipes',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
              ),
            ),
            if (activity.errorMessage.value.isNotEmpty)
              SliverToBoxAdapter(
                child: ListTile(
                  title: Text(activity.errorMessage.value),
                  trailing: IconButton(
                    onPressed: activity.loadActivity,
                    icon: const Icon(Icons.refresh),
                  ),
                ),
              ),
            _section(
              context,
              title: 'Favorite recipes',
              meals: _filtered(favorites.favorites),
              emptyMessage: 'Save a recipe with the bookmark button.',
              isList: true,
            ),
            _section(
              context,
              title: 'Recently Viewed',
              meals: _filtered(activity.recentlyViewed),
              emptyMessage: 'Recipes you view will appear here.',
            ),
            _section(
              context,
              title: 'Made It',
              meals: _filtered(activity.cookedMeals),
              emptyMessage: 'Recipes you have cooked will appear here.',
            ),
            _section(
              context,
              title: 'Breakfast',
              meals: _filtered(home.breakfastMeals),
              emptyMessage: home.isDiscoveriesLoading.value
                  ? 'Loading breakfast recipes…'
                  : 'Breakfast recipes are not available right now.',
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 22)),
          ],
        );
      }),
    );
  }

  Widget _section(
    BuildContext context, {
    required String title,
    required List<Meal> meals,
    required String emptyMessage,
    bool isList = false,
  }) {
    if (query.isNotEmpty && meals.isEmpty) return const SliverToBoxAdapter();
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF242825),
                    ),
                  ),
                ),
                if (meals.isNotEmpty)
                  TextButton(
                    onPressed: () => _showAll(context, title, meals),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF109B70),
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('See all'),
                  ),
              ],
            ),
          ),
          if (meals.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 13),
              child: Text(
                emptyMessage,
                style: const TextStyle(color: Color(0xFF858A87), fontSize: 12),
              ),
            )
          else if (isList)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: meals
                    .take(3)
                    .map(
                      (meal) => Padding(
                        padding: const EdgeInsets.only(bottom: 9),
                        child: _SavedMealRow(meal: meal),
                      ),
                    )
                    .toList(),
              ),
            )
          else
            SizedBox(
              height: 153,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: meals.take(8).length,
                separatorBuilder: (_, _) => const SizedBox(width: 11),
                itemBuilder: (context, index) {
                  final meal = meals[index];
                  return _BookmarkTile(meal: meal);
                },
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _showAll(BuildContext context, String title, List<Meal> meals) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.82,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 2, 20, 12),
                child: Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  itemCount: meals.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 9),
                  itemBuilder: (context, index) {
                    final meal = meals[index];
                    return MealCard(
                      meal: meal,
                      isFavorite: title == 'Saved recipes',
                      onTap: () => Get.to(() => MealDetailScreen(meal: meal)),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SavedMealRow extends StatelessWidget {
  const _SavedMealRow({required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(() => MealDetailScreen(meal: meal)),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAF9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            FoodImage(
              imageUrl: meal.imageUrl,
              width: 70,
              height: 70,
              borderRadius: 12,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                meal.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF252A27),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Icon(Icons.chevron_right, color: Color(0xFF929894)),
            ),
          ],
        ),
      ),
    );
  }
}

class _BookmarkTile extends StatelessWidget {
  const _BookmarkTile({required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 126,
      child: InkWell(
        onTap: () => Get.to(() => MealDetailScreen(meal: meal)),
        borderRadius: BorderRadius.circular(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoodImage(
              imageUrl: meal.imageUrl,
              width: 126,
              height: 100,
              borderRadius: 13,
            ),
            const SizedBox(height: 7),
            Text(
              meal.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF252A27),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
