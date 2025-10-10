import 'package:flutter_project_2_3/routes/routes.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashscreenController extends GetxController {
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    checkLogin();
  }

  void checkLogin() async {
    await Future.delayed(Duration(seconds: 5));
    final pref = await SharedPreferences.getInstance();

    final saveUsername = pref.getString("username");
    final savePassword = pref.getString("password");

    if (saveUsername != null) {
      Get.offAllNamed(AppRouter.mainMenu);
    } else {
      Get.offAllNamed(AppRouter.loginPage);
    }
  }
}