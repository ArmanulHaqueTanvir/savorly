import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../controllers/shell_controller.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';
import 'meal_detail_screen.dart';

class MainScreen extends GetView<ShellController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final selectedIndex = controller.selectedTab.value;
      return Scaffold(
        body: IndexedStack(
          index: selectedIndex,
          children: const [
            HomeScreen(),
            SearchScreen(),
            FavoritesScreen(),
            ProfileScreen(),
          ],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: controller.isSearchFocused.value
            ? null
            : FloatingActionButton(
                heroTag: 'random-recipe',
                onPressed: () async {
                  final meal = await Get.find<HomeController>()
                      .loadRandomMeal();
                  if (meal != null) Get.to(() => MealDetailScreen(meal: meal));
                },
                backgroundColor: const Color(0xFF109B70),
                foregroundColor: Colors.white,
                elevation: 4,
                shape: const CircleBorder(),
                child: const Icon(Icons.add, size: 30),
              ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: SizedBox(
            height: 72,
            child: BottomAppBar(
              // color: const Color.fromARGB(255, 143, 179, 167),
              color: Colors.grey[100],
              elevation: 12,
              surfaceTintColor: Colors.white,
              shape: const CircularNotchedRectangle(),
              notchMargin: 10,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavButton(
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home,
                    selected: selectedIndex == 0,
                    label: 'Home',
                    onTap: () => controller.selectTab(0),
                  ),
                  _NavButton(
                    icon: Icons.search,
                    selected: selectedIndex == 1,
                    label: 'Search',
                    onTap: () => controller.selectTab(1),
                  ),
                  const SizedBox(width: 52),
                  _NavButton(
                    icon: Icons.bookmark_border,
                    selectedIcon: Icons.bookmark,
                    selected: selectedIndex == 2,
                    label: 'Favorites',
                    onTap: () => controller.selectTab(2),
                  ),
                  _NavButton(
                    icon: Icons.person_outline,
                    selectedIcon: Icons.person,
                    selected: selectedIndex == 3,
                    label: 'Profile',
                    onTap: () => controller.selectTab(3),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.icon,
    required this.selected,
    required this.label,
    required this.onTap,
    this.selectedIcon,
  });

  final IconData icon;
  final IconData? selectedIcon;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: IconButton(
        tooltip: label,
        onPressed: onTap,
        icon: Icon(
          selected ? selectedIcon ?? icon : icon,
          color: selected ? const Color(0xFF109B70) : const Color(0xFF9A9D9B),
          size: 27,
        ),
      ),
    );
  }
}
