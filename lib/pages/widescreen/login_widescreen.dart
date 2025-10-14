import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/auth_controller.dart';
import 'package:flutter_project_2_3/widgets/button_widget.dart';
import 'package:flutter_project_2_3/widgets/color.dart';
import 'package:flutter_project_2_3/widgets/textfield.dart';
import 'package:get/get.dart';

class LoginWidescreenPage extends StatelessWidget {
  LoginWidescreenPage({super.key});
  final controller = Get.find<AuthController>();
  final ValueNotifier<bool> hidePass = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 137, 208, 255),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(255, 137, 208, 255),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    //lgo jdl
                    Flexible(
                      flex: 1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset('assets/log.png', height: 56),
                          const SizedBox(height: 8),
                          const Text(
                            'Todolist App',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 40),

                    //sisi knn lgn
                    Flexible(
                      flex: 1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: 350,
                            child: AppTextField(
                              label: 'Username',
                              prefixIcon: const Icon(Icons.person_outline),
                              controller: controller.username,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: 350,
                            child: ValueListenableBuilder<bool>(
                              valueListenable: hidePass,
                              builder: (context, value, _) {
                                return AppTextField(
                                  label: 'Password',
                                  obscureText: value,
                                  prefixIcon: const Icon(Icons.lock_outline),
                                  controller: controller.password,
                                  suffixIcon: IconButton(
                                    onPressed: () =>
                                        hidePass.value = !value,
                                    icon: Icon(
                                      value
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 30),
                          AppButton(
                            text: 'Login',
                            textcolor: AppColor.neutrallight,
                            backgroundcolor: AppColor.primaryblue,
                            onPressed: () {
                              controller.auth();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
