// lib/modules/see_all_playlists/controllers/see_all_playlists_controller.dart
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SeeAllPlaylistsController extends GetxController {
  final List<Map<String, dynamic>> allPlaylists = [
    {
      'title': "Today's Top Hits",
      'description': 'The hottest hits right now',
      'image': 'https://i.scdn.co/image/ab67616d0000b273479a474d5b5c5f6c6e2e0e8b5c',
      'trackCount': 50,
      'duration': '3h 15min',
      'likes': '2.5M',
    },
    {
      'title': 'Chill Vibes',
      'description': 'Relax and unwind',
      'image': 'https://i.scdn.co/image/ab67616d0000b273f4c8c5e5b5c5f6c6e2e0e8b5c',
      'trackCount': 75,
      'duration': '4h 30min',
      'likes': '1.8M',
    },
    {
      'title': 'Workout Mix',
      'description': 'High energy tracks',
      'image': 'https://i.scdn.co/image/ab67616d0000b273479a474d5b5c5f6c6e2e0e8b5c',
      'trackCount': 30,
      'duration': '1h 45min',
      'likes': '3.2M',
    },
    {
      'title': 'Focus Flow',
      'description': 'Deep concentration music',
      'image': 'https://i.scdn.co/image/ab67616d0000b273f4c8c5e5b5c5f6c6e2e0e8b5c',
      'trackCount': 40,
      'duration': '2h 50min',
      'likes': '980K',
    },
    {
      'title': 'Party Starter',
      'description': 'Get the party going',
      'image': 'https://i.scdn.co/image/ab67616d0000b273479a474d5b5c5f6c6e2e0e8b5c',
      'trackCount': 60,
      'duration': '3h 40min',
      'likes': '1.5M',
    },
    {
      'title': 'Sleep Sounds',
      'description': 'Peaceful sleeping music',
      'image': 'https://i.scdn.co/image/ab67616d0000b273f4c8c5e5b5c5f6c6e2e0e8b5c',
      'trackCount': 25,
      'duration': '8h 00min',
      'likes': '2.1M',
    },
  ];

  final isLoading = false.obs;
  final searchQuery = ''.obs;
  final selectedCategory = 'all'.obs;

  @override
  void onInit() {
    super.onInit();
    loadPlaylists();
  }

  Future<void> loadPlaylists() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    isLoading.value = false;
  }

  List<Map<String, dynamic>> get filteredPlaylists {
    var playlists = allPlaylists;
    
    if (searchQuery.value.isNotEmpty) {
      playlists = playlists.where((playlist) {
        return playlist['title'].toString().toLowerCase().contains(searchQuery.value.toLowerCase()) ||
               playlist['description'].toString().toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    }
    
    return playlists;
  }

  void onPlaylistTap(Map<String, dynamic> playlist) {
    Get.toNamed('/playlist-detail', arguments: playlist);
  }

  void onCategoryChanged(String category) {
    selectedCategory.value = category;
  }
}