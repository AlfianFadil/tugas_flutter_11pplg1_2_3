
import 'package:flutter_project_2_3/controllers/auth_controller.dart';
import 'package:flutter_project_2_3/controllers/bottom_controller.dart';
import 'package:flutter_project_2_3/controllers/home_controller.dart';
import 'package:flutter_project_2_3/controllers/todo_controller.dart';
import 'package:get/get.dart';


class TodoBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
    Get.lazyPut<BottomNavController>(() => BottomNavController());
    Get.lazyPut<TodoController>(() => TodoController());
    Get.lazyPut<SwitchController>(() => SwitchController());
  }
}