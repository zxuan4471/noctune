import 'package:get/get.dart';
import '../../login/views/login_view.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    Future.delayed(const Duration(seconds: 3), () {
      Get.off(() => const LoginView()); // Ganti halaman ke Login
    });
  }
}
