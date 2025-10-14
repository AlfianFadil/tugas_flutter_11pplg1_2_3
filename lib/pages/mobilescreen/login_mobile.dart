import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/controllers/auth_controller.dart';
import 'package:flutter_project_2_3/widgets/button_widget.dart';
import 'package:flutter_project_2_3/widgets/color.dart';
import 'package:flutter_project_2_3/widgets/textfield.dart';
import 'package:get/get.dart';

class LoginMobilescreenPage extends StatelessWidget {
  LoginMobilescreenPage({super.key});
  final controller = Get.find<AuthController>();
  final ValueNotifier<bool> hidePass = ValueNotifier(true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color.fromARGB(255, 92, 210, 239),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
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
                    const SizedBox(height: 30),

                    // email
                    AppTextField(
                      label: 'Username',
                      prefixIcon: const Icon(Icons.person_outline),
                      controller: controller.username,
                    ),
                    const SizedBox(height: 15),

                    // password + toggle show/hide
                    ValueListenableBuilder<bool>(
                      valueListenable: hidePass,
                      builder: (context, value, _) {
                        return AppTextField(
                          label: 'Password',
                          obscureText: value,
                          prefixIcon: const Icon(Icons.lock_outline),
                          controller: controller.password,
                          suffixIcon: IconButton(
                            onPressed: () => hidePass.value = !value,
                            icon: Icon(
                              value ? Icons.visibility : Icons.visibility_off,
                            ),
                          ),
                        );
                      },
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
            ),
          ),
        ),
      ),
    );
  }
}