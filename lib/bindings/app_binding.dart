import 'package:get/get.dart';

import '../controllers/favorites_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/recipe_activity_controller.dart';
import '../controllers/search_controller.dart';
import '../controllers/shell_controller.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../services/recipe_activity_storage.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MealApi());
    Get.put(FavoritesStorage());
    Get.put(RecipeActivityStorage());
    Get.put(FavoritesController(Get.find<FavoritesStorage>()));
    Get.put(RecipeActivityController(Get.find<RecipeActivityStorage>()));
    Get.put(HomeController(Get.find<MealApi>()));
    Get.put(SearchController(Get.find<MealApi>()));
    Get.put(ShellController());
  }
}
