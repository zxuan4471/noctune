// lib/modules/see_all_recently/bindings/see_all_recently_binding.dart
import 'package:get/get.dart';
import '../controllers/see_all_recently_controller.dart';

class SeeAllRecentlyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SeeAllRecentlyController>(
      () => SeeAllRecentlyController(),
    );
  }
}