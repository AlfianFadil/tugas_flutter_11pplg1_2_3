import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/bottom_controller.dart';
import 'package:flutter_project_2_3/pages/mobilescreen/dashbord_mobile.dart';
import 'package:flutter_project_2_3/pages/widescreen/dashboard_widescreen.dart';
import 'package:get/get.dart';


class MainMenu extends StatelessWidget {
  MainMenu({super.key});
  final controller = Get.find<BottomNavController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateScreen(constraints);

          return Obx(
            () => controller.isMobile.value
                ? MainMenuMobilescreen()
                : MainMenuWidescreenPage(),
          );
        },
      ),
    );
  }
}