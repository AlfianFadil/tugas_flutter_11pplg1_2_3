import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/routes/pages.dart';
import 'package:flutter_project_2_3/routes/routes.dart';
import 'package:flutter_project_2_3/widgets/color.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColor.primarydark),
      ),
      initialRoute: AppRouter.splashScreen,
      getPages: AppPages.pages,
    );
  }
}