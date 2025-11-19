// lib/modules/see_all_genres/controllers/see_all_genres_controller.dart
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SeeAllGenresController extends GetxController {
  final List<Map<String, dynamic>> allGenres = [
    {
      'title': 'Kpop',
      'color': 0xFF4CAF50,
      'count': 234,
      'description': 'Korean Pop Music',
    },
    {
      'title': 'Indie',
      'color': 0xFFE91E63,
      'count': 156,
      'description': 'Independent Music',
    },
    {
      'title': 'Rock',
      'color': 0xFF2196F3,
      'count': 189,
      'description': 'Rock & Roll',
    },
    {
      'title': 'Pop',
      'color': 0xFFFF9800,
      'count': 267,
      'description': 'Popular Music',
    },
    {
      'title': 'Jazz',
      'color': 0xFF9C27B0,
      'count': 98,
      'description': 'Jazz & Blues',
    },
    {
      'title': 'Classical',
      'color': 0xFF607D8B,
      'count': 145,
      'description': 'Classical Music',
    },
    {
      'title': 'Electronic',
      'color': 0xFF00BCD4,
      'count': 203,
      'description': 'EDM & Electronic',
    },
    {
      'title': 'Hip Hop',
      'color': 0xFF795548,
      'count': 178,
      'description': 'Hip Hop & Rap',
    },
  ];

  final isLoading = false.obs;
  final searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadGenres();
  }

  Future<void> loadGenres() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500));
    isLoading.value = false;
  }

  List<Map<String, dynamic>> get filteredGenres {
    if (searchQuery.value.isEmpty) {
      return allGenres;
    }
    return allGenres.where((genre) {
      return genre['title'].toString().toLowerCase().contains(searchQuery.value.toLowerCase());
    }).toList();
  }

  void onGenreTap(Map<String, dynamic> genre) {
    Get.toNamed('/genre-detail', arguments: genre);
  }
}