// lib/routes/app_routes.dart
part of 'app_pages.dart';

abstract class Routes {
  static const splash = _Paths.splash;
  static const login = _Paths.login;
  static const signup = _Paths.signup;
  static const home = _Paths.home;
  static const seeAllGenres = _Paths.seeAllGenres;
  static const seeAllRecently = _Paths.seeAllRecently;
  static const seeAllPlaylists = _Paths.seeAllPlaylists;
}

abstract class _Paths {
  static const splash = '/splash';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const seeAllGenres = '/see-all-genres';
  static const seeAllRecently = '/see-all-recently';
  static const seeAllPlaylists = '/see-all-playlists';
}