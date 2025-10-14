import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/auth_controller.dart';
import 'package:flutter_project_2_3/widgets/button_widget.dart';
import 'package:flutter_project_2_3/widgets/color.dart';
import 'package:flutter_project_2_3/widgets/profilecard_widget.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/instance_manager.dart';

class ProfileWidescreenPager extends StatelessWidget {
  ProfileWidescreenPager({super.key});
  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 137, 208, 255),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(255, 137, 208, 255),

        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      flex: 1,
                      child: ProfileCard(
                        imagePath: 'assets/alfi.jpg',
                        name: "Alfian fadil",
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      flex: 1,
                      child: ProfileCard(
                        imagePath: 'assets/Aldiky.jpg',
                        name: "Aldikky Arfian",
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: 500,
                child: AppButton(
                  text: "Logout",
                  textcolor: AppColor.neutrallight,
                  backgroundcolor: AppColor.secondaryred,
                  onPressed: () {
                    Get.dialog(
                      AlertDialog(
                        title: const Text("Confirm Logout"),
                        content: const Text("Are you sure you want to log out?"),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: const Text("No"),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              controller.logout();
                            },
                            child: const Text("Yes"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
