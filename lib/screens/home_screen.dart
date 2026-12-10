import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app_config.dart';
import '../controllers/home_controller.dart';
import '../controllers/shell_controller.dart';
import '../models/category.dart';
import '../models/meal.dart';
import '../widgets/async_message.dart';
import '../widgets/food_image.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';
import 'meal_list_screen.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Obx(() {
        if (controller.isLoading.value && controller.categories.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF109B70)),
          );
        }
        if (controller.errorMessage.value.isNotEmpty &&
            controller.categories.isEmpty) {
          return AsyncMessage(
            message: controller.errorMessage.value,
            onRetry: controller.loadCategories,
          );
        }
        return RefreshIndicator(
          color: const Color(0xFF109B70),
          onRefresh: controller.loadCategories,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _welcome(context),
                _searchBar(context),
                _sectionHeading(
                  context,
                  'Categories',
                  onSeeAll: () => _showCategories(context),
                ),
                _categories(),
                _sectionHeading(
                  context,
                  'Recommendation',
                  onSeeAll: () => Get.to(
                    () => _MealCollectionScreen(
                      title: 'Recommendation',
                      meals: controller.recommendations,
                    ),
                  ),
                ),
                _mealSection(
                  context,
                  controller.recommendations,
                  isLoading: controller.isDiscoveriesLoading.value,
                ),
                _sectionHeading(
                  context,
                  'Recipes of the week',
                  onSeeAll: () => Get.to(
                    () => _MealCollectionScreen(
                      title: 'Recipes of the week',
                      meals: controller.recipesOfWeek,
                    ),
                  ),
                ),
                _mealSection(
                  context,
                  controller.recipesOfWeek,
                  isLoading: controller.isDiscoveriesLoading.value,
                ),
                if (controller.discoveriesError.value.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 2, 20, 10),
                    child: TextButton.icon(
                      onPressed: controller.loadDiscoveries,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Could not load recipes. Try again.'),
                    ),
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _welcome(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, ${AppConfig.studentName}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF858A87),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'What would you like\nto cook today?',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: const Color(0xFF202422),
                    fontSize: 22,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () => Get.find<ShellController>().selectTab(3),
            borderRadius: BorderRadius.circular(26),
            child: CircleAvatar(
              radius: 21,
              backgroundColor: Color(0xFFE7F4EE),
              backgroundImage: const AssetImage(AppConfig.studentPhoto),
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
      child: Material(
        color: const Color(0xFFF7F8F7),
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: _openSearch,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                const Icon(Icons.search, color: Color(0xFF9A9D9B), size: 21),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Search any recipes',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF9A9D9B),
                    ),
                  ),
                ),
                const Icon(
                  Icons.tune_rounded,
                  color: Color(0xFF555B58),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionHeading(
    BuildContext context,
    String title, {
    required VoidCallback onSeeAll,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 19,
                fontWeight: FontWeight.w900,
                color: const Color(0xFF242825),
              ),
            ),
          ),
          TextButton(
            onPressed: onSeeAll,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFF109B70),
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('See all', style: TextStyle(fontSize: 15)),
          ),
        ],
      ),
    );
  }

  Widget _categories() {
    return SizedBox(
      height: 82,
      // width: 100.w,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: controller.categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final category = controller.categories[index];
          final selected = category.name == 'Beef';
          return _CategoryPill(
            category: category,
            selected: selected,
            onTap: () => Get.to(() => MealListScreen(category: category)),
          );
        },
      ),
    );
  }

  Widget _mealSection(
    BuildContext context,
    List<Meal> meals, {
    required bool isLoading,
  }) {
    if (isLoading && meals.isEmpty) {
      return const SizedBox(
        height: 197,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF109B70)),
        ),
      );
    }
    if (meals.isEmpty) {
      return const SizedBox(
        height: 62,
        child: Center(
          child: Text(
            'Recipes will appear here shortly.',
            style: TextStyle(color: Color(0xFF858A87)),
          ),
        ),
      );
    }
    return SizedBox(
      height: 197,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: meals.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final meal = meals[index];
          return _MealTile(
            meal: meal,
            onTap: () => Get.to(() => MealDetailScreen(meal: meal)),
          );
        },
      ),
    );
  }

  void _openSearch() => Get.find<ShellController>().selectTab(1);

  Future<void> _showCategories(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 18),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 12),
              child: Text(
                'Choose a category',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            ...controller.categories.map(
              (category) => ListTile(
                leading: CircleAvatar(
                  backgroundColor: category.id == 1
                      ? const Color(0xFF109B70)
                      : const Color(0xFFE7F4EE),

                  child: Icon(
                    _categoryIcon(category.name),
                    color: const Color(0xFF109B70),
                  ),
                ),
                title: Text(category.name),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).pop();
                  Get.to(() => MealListScreen(category: category));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryPill extends StatelessWidget {
  const _CategoryPill({
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final Category category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : const Color(0xFF434946);
    return SizedBox(
      width: 68,
      child: Material(
        color: selected ? const Color(0xFF109B70) : const Color(0xFFF7F8F7),
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(_categoryIcon(category.name), size: 22, color: foreground),
              const SizedBox(height: 7),
              Text(
                category.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: foreground,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MealTile extends StatelessWidget {
  const _MealTile({required this.meal, required this.onTap});

  final Meal meal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 158,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoodImage(
              imageUrl: meal.imageUrl,
              width: 158,
              height: 137,
              borderRadius: 14,
            ),
            const SizedBox(height: 8),
            Text(
              meal.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF262B28),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'View recipe',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: const Color(0xFF858A87),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

IconData _categoryIcon(String name) {
  switch (name.toLowerCase()) {
    case 'breakfast':
      return Icons.free_breakfast_outlined;
    case 'lunch':
      return Icons.lunch_dining_outlined;
    case 'dinner':
      return Icons.dinner_dining_outlined;
    case 'dessert':
      return Icons.cake_outlined;
    case 'seafood':
      return Icons.set_meal_outlined;
    case 'chicken':
      return Icons.egg_alt_outlined;
    case 'pasta':
      return Icons.ramen_dining_outlined;
    default:
      return Icons.restaurant_menu_outlined;
  }
}

class _MealCollectionScreen extends StatelessWidget {
  const _MealCollectionScreen({required this.title, required this.meals});

  final String title;
  final List<Meal> meals;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: meals.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final meal = meals[index];
          return MealCard(
            meal: meal,
            onTap: () => Get.to(() => MealDetailScreen(meal: meal)),
          );
        },
      ),
    );
  }
}
