// lib/modules/see_all_recently/controllers/see_all_recently_controller.dart
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SeeAllRecentlyController extends GetxController {
  final List<Map<String, dynamic>> allRecentlyAdded = [
    {
      'title': 'Superache',
      'artist': 'Conan Gray',
      'image': 'https://i.scdn.co/image/ab67616d0000b273613f4473b3324638d9307396',
      'duration': '3:45',
      'album': 'Superache',
      'plays': '1.2M',
    },
    {
      'title': 'DAWN FM',
      'artist': 'The Weeknd',
      'image': 'https://i.scdn.co/image/ab67616d0000b273a2b8c50d8a50c9b4174e25c6',
      'duration': '4:12',
      'album': 'DAWN FM',
      'plays': '3.5M',
    },
    {
      'title': 'Planet Her',
      'artist': 'Doja Cat',
      'image': 'https://i.scdn.co/image/ab67616d0000b273e88a0e8b5c5f6c6e2e0e8b5c',
      'duration': '3:28',
      'album': 'Planet Her',
      'plays': '2.8M',
    },
    {
      'title': 'Fine Line',
      'artist': 'Harry Styles',
      'image': 'https://i.scdn.co/image/ab67616d0000b273f4c8c5e5b5c5f6c6e2e0e8b5c',
      'duration': '3:38',
      'album': 'Fine Line',
      'plays': '4.1M',
    },
    {
      'title': 'SOUR',
      'artist': 'Olivia Rodrigo',
      'image': 'https://i.scdn.co/image/ab67616d0000b273a2b8c50d8a50c9b4174e25c7',
      'duration': '3:58',
      'album': 'SOUR',
      'plays': '5.2M',
    },
  ];

  final isLoading = false.obs;
  final sortOption = 'recently_added'.obs;
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadRecentlyAdded();
  }

  Future<void> loadRecentlyAdded() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    isLoading.value = false;
  }

  List<Map<String, dynamic>> get filteredSongs {
    var songs = allRecentlyAdded;
    
    if (searchQuery.value.isNotEmpty) {
      songs = songs.where((song) {
        return song['title'].toString().toLowerCase().contains(searchQuery.value.toLowerCase()) ||
               song['artist'].toString().toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    }
    
    // Apply sorting
    switch (sortOption.value) {
      case 'title':
        songs.sort((a, b) => a['title'].toString().compareTo(b['title'].toString()));
        break;
      case 'artist':
        songs.sort((a, b) => a['artist'].toString().compareTo(b['artist'].toString()));
        break;
      case 'plays':
        songs.sort((a, b) => b['plays'].toString().compareTo(a['plays'].toString()));
        break;
    }
    
    return songs;
  }

  void onSongTap(Map<String, dynamic> song) {
    Get.toNamed('/player', arguments: song);
  }

  void onSortChanged(String value) {
    sortOption.value = value;
  }
}