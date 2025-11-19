// lib/routes/app_pages.dart
import 'package:get/get.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/signup/views/signup_view.dart';
import '../modules/signup/bindings/signup_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/see_all_genres/bindings/see_all_genres_binding.dart';
import '../modules/see_all_genres/views/see_all_genres_view.dart';
import '../modules/see_all_recently/bindings/see_all_recently_binding.dart';
import '../modules/see_all_recently/views/see_all_recently_view.dart';
import '../modules/see_all_playlists/bindings/see_all_playlists_binding.dart';
import '../modules/see_all_playlists/views/see_all_playlists_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.splash;

  static final routes = [
    // Splash Page
    GetPage(
      name: _Paths.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    
    // Authentication Pages
    GetPage(
      name: _Paths.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.signup,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    
    // Main Pages
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    
    // See All Pages
    GetPage(
      name: _Paths.seeAllGenres,
      page: () => const SeeAllGenresView(),
      binding: SeeAllGenresBinding(),
    ),
    GetPage(
      name: _Paths.seeAllRecently,
      page: () => const SeeAllRecentlyView(),
      binding: SeeAllRecentlyBinding(),
    ),
    GetPage(
      name: _Paths.seeAllPlaylists,
      page: () => const SeeAllPlaylistsView(),
      binding: SeeAllPlaylistsBinding(),
    ),
  ];
}