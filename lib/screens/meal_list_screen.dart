import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/category_meals_controller.dart';
import '../models/category.dart';
import '../services/meal_api.dart';
import '../widgets/async_message.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  const MealListScreen({required this.category, super.key});

  final Category category;

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  late final CategoryMealsController controller;
  late final String tag;

  @override
  void initState() {
    super.initState();
    tag = '${widget.category.id}-${identityHashCode(this)}';
    controller = Get.put(
      CategoryMealsController(widget.category, Get.find<MealApi>()),
      tag: tag,
    );
  }

  @override
  void dispose() {
    Get.delete<CategoryMealsController>(tag: tag);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: Obx(() {
        if (controller.isLoading.value && controller.meals.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.errorMessage.value.isNotEmpty &&
            controller.meals.isEmpty) {
          return AsyncMessage(
            message: controller.errorMessage.value,
            onRetry: controller.loadMeals,
          );
        }
        if (controller.meals.isEmpty) {
          return const Center(child: Text('No meals found in this category.'));
        }

        return RefreshIndicator(
          onRefresh: controller.loadMeals,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: controller.meals.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final meal = controller.meals[index];
              return MealCard(
                meal: meal,
                onTap: () => Get.to(() => MealDetailScreen(meal: meal)),
              );
            },
          ),
        );
      }),
    );
  }
}
