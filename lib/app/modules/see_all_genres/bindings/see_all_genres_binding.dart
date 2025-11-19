// lib/modules/see_all_genres/bindings/see_all_genres_binding.dart
import 'package:get/get.dart';
import '../controllers/see_all_genres_controller.dart';

class SeeAllGenresBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SeeAllGenresController>(
      () => SeeAllGenresController(),
    );
  }
}