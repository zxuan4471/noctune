// lib/app/modules/home/controllers/home_controller.dart
import 'package:get/get.dart';
// PERBAIKI PATH IMPORT INI:
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  // ... (kode controller lainnya tidak berubah)
  final genres = [
    {
      'title': 'Kpop',
      'color': 0xFF4CAF50,
      'count': 234,
    },
    {
      'title': 'Indie',
      'color': 0xFFE91E63,
      'count': 156,
    },
    {
      'title': 'Rock',
      'color': 0xFF2196F3,
      'count': 189,
    },
    {
      'title': 'Pop',
      'color': 0xFFFF9800,
      'count': 267,
    },
  ];

  final recentlyAdded = [
    {
      'title': 'Superache',
      'artist': 'Conan Gray',
      'image': 'https://i.scdn.co/image/ab67616d0000b273613f4473b3324638d9307396',
    },
    {
      'title': 'DAWN FM',
      'artist': 'The Weeknd',
      'image': 'https://i.scdn.co/image/ab67616d0000b273a2b8c50d8a50c9b4174e25c6',
    },
    {
      'title': 'Planet Her',
      'artist': 'Doja Cat',
      'image': 'https://i.scdn.co/image/ab67616d0000b273e88a0e8b5c5f6c6e2e0e8b5c',
    },
    {
      'title': 'Fine Line',
      'artist': 'Harry Styles',
      'image': 'https://i.scdn.co/image/ab67616d0000b273f4c8c5e5b5c5f6c6e2e0e8b5c',
    },
  ];

  final popularPlaylists = [
    {
      'title': 'Today\'s Top Hits',
      'description': 'The hottest hits right now',
      'image': 'https://i.scdn.co/image/ab67616d0000b273479a474d5b5c5f6c6e2e0e8b5c',
    },
    {
      'title': 'Chill Vibes',
      'description': 'Relax and unwind',
      'image': 'https://i.scdn.co/image/ab67616d0000b273f4c8c5e5b5c5f6c6e2e0e8b5c',
    },
    {
      'title': 'Workout Mix',
      'description': 'High energy tracks',
      'image': 'https://i.scdn.co/image/ab67616d0000b273479a474d5b5c5f6c6e2e0e8b5c',
    },
    {
      'title': 'Focus Flow',
      'description': 'Deep concentration music',
      'image': 'https://i.scdn.co/image/ab67616d0000b273f4c8c5e5b5c5f6c6e2e0e8b5c',
    },
  ];

  // Navigation methods
  void goToSeeAllGenres() {
    Get.toNamed(Routes.seeAllGenres);
  }

  void goToSeeAllRecently() {
    Get.toNamed(Routes.seeAllRecently);
  }

  void goToSeeAllPlaylists() {
    Get.toNamed(Routes.seeAllPlaylists);
  }

  void onGenreTap(Map<String, dynamic> genre) {
    Get.snackbar('Genre', 'Opening ${genre['title']}');
  }

  void onSongTap(Map<String, dynamic> song) {
    Get.snackbar('Now Playing', song['title']);
  }

  void onPlaylistTap(Map<String, dynamic> playlist) {
    Get.snackbar('Playlist', 'Opening ${playlist['title']}');
  }
}