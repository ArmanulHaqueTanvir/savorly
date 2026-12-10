import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app_config.dart';
import '../controllers/favorites_controller.dart';
import '../controllers/recipe_activity_controller.dart';
import 'about_dialog.dart' as app_about;

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Get.find<FavoritesController>();
    final activity = Get.find<RecipeActivityController>();
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
        children: [
          Text(
            'Profile',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF202422),
            ),
          ),
          const SizedBox(height: 26),
          Center(
            child: CircleAvatar(
              radius: 42,
              backgroundColor: Color(0xFFE7F4EE),
              backgroundImage: const AssetImage(AppConfig.studentPhoto),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              'Hello,${AppConfig.studentName}',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 5),
          const Center(
            child: Text(
              'Your kitchen, your recipes.',
              style: TextStyle(color: Color(0xFF858A87)),
            ),
          ),
          const SizedBox(height: 28),
          Obx(
            () => Container(
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F8F7),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ProfileStat(
                    value: '${favorites.favorites.length}',
                    label: 'Saved',
                  ),
                  Container(width: 1, height: 38, color: Colors.black12),
                  _ProfileStat(
                    value: '${activity.cookedMeals.length}',
                    label: 'Cooked',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          _ProfileAction(
            icon: Icons.info_outline,
            title: 'About ',
            onTap: () => app_about.showAboutDialog(context),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF109B70),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: Color(0xFF858A87), fontSize: 12),
        ),
      ],
    );
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({required this.icon, required this.title, this.onTap});

  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      tileColor: const Color(0xFFF9FAF9),
      leading: Icon(icon, color: const Color(0xFF109B70)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: onTap == null
          ? null
          : const Icon(Icons.chevron_right, color: Color(0xFF929894)),
    );
  }
}
