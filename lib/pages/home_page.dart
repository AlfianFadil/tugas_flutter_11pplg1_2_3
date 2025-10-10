import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/home_controller.dart';
import 'package:flutter_project_2_3/pages/mobilescreen/home_mobile.dart';
import 'package:flutter_project_2_3/pages/widescreen/home_widescreen.dart';
import 'package:get/get.dart';


class HomePage extends StatelessWidget {
  HomePage({super.key});
  final controller = Get.find<SwitchController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateScreen(constraints);

          return Obx(
            () => controller.isMobile.value
                ? HomeMobilescreenPage()
                : HomeWidescreenPage(),
          );
        },
      ),
    );
  }
}