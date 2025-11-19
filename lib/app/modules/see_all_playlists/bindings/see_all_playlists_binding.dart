// lib/modules/see_all_playlists/bindings/see_all_playlists_binding.dart
import 'package:get/get.dart';
import '../controllers/see_all_playlists_controller.dart';

class SeeAllPlaylistsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SeeAllPlaylistsController>(
      () => SeeAllPlaylistsController(),
    );
  }
}