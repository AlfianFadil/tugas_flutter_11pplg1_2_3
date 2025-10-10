import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/home_controller.dart';
import 'package:flutter_project_2_3/pages/mobilescreen/login_mobile.dart';
import 'package:flutter_project_2_3/pages/widescreen/login_widescreen.dart';
import 'package:get/get.dart';


class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final controller = Get.find<SwitchController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateScreen(constraints);

          return Obx(
            () => controller.isMobile.value
                ? LoginMobilescreenPage()
                : LoginWidescreenPage(),
          );
        },
      ),
    );
  }
}