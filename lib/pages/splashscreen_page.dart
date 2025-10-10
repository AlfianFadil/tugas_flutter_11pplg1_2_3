import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/splashscreen_controller.dart';
import 'package:flutter_project_2_3/widgets/color.dart';
import 'package:get/instance_manager.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';


class SplashscreenPage extends StatelessWidget {
  SplashscreenPage({super.key});

  final controller = Get.find<SplashscreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: LoadingAnimationWidget.horizontalRotatingDots(
          color: AppColor.primarydark,
          size: 50,
        ),
      ),
    );
  }
}