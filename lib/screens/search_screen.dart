import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/search_controller.dart' as app_search;
import '../controllers/shell_controller.dart';
import '../widgets/async_message.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final controller = Get.find<app_search.SearchController>();
  final textController = TextEditingController();
  final focusNode = FocusNode();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    focusNode.removeListener(_onFocusChanged);
    focusNode.dispose();
    textController.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    Get.find<ShellController>().setSearchFocused(focusNode.hasFocus);
  }

  void _onQueryChanged(String query) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 450), () {
      controller.search(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
            child: Text(
              'Search',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF202422),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
            child: TextField(
              controller: textController,
              focusNode: focusNode,
              onChanged: _onQueryChanged,
              textInputAction: TextInputAction.search,
              onSubmitted: (query) {
                _debounce?.cancel();
                controller.search(query);
                focusNode.unfocus();
              },
              decoration: InputDecoration(
                hintText: 'Search any recipes',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  tooltip: 'Clear search',
                  onPressed: () {
                    textController.clear();
                    _onQueryChanged('');
                  },
                  icon: const Icon(Icons.close),
                ),
              ),
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF109B70)),
                );
              }
              if (controller.errorMessage.value.isNotEmpty) {
                return AsyncMessage(
                  message: controller.errorMessage.value,
                  onRetry: () => controller.search(textController.text),
                );
              }
              if (!controller.hasSearched.value) {
                return _emptyState(
                  icon: Icons.search_rounded,
                  title: 'Find your next favorite',
                  message: 'Search recipes by meal name or ingredient.',
                );
              }
              if (controller.results.isEmpty) {
                return _emptyState(
                  icon: Icons.no_meals_outlined,
                  title: 'No recipes found',
                  message: 'Try a different name or ingredient.',
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                itemCount: controller.results.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final meal = controller.results[index];
                  return MealCard(
                    meal: meal,
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      Get.to(() => MealDetailScreen(meal: meal));
                    },
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _emptyState({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: const Color(0xFFB7C7BE)),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF303633),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Color(0xFF858A87), height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
