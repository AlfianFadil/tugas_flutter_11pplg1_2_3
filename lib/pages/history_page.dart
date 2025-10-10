import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/home_controller.dart';
import 'package:flutter_project_2_3/pages/mobilescreen/history_mobile.dart';
import 'package:flutter_project_2_3/pages/widescreen/history_widescreen.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/instance_manager.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});
  final controller = Get.find<SwitchController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          controller.updateScreen(constraints);

          return Obx(
            () => controller.isMobile.value
                ? HistoryMobilescreen()
                : HistoryWidescreenPage(),
          );
        },
      ),
    );
  }
}