import 'package:flutter_project_2_3/bindings/app_binding.dart';
import 'package:flutter_project_2_3/bindings/splashscreen_binding.dart';
import 'package:flutter_project_2_3/pages/add_todo_page.dart';
import 'package:flutter_project_2_3/pages/dashboard_page.dart';
import 'package:flutter_project_2_3/pages/history_page.dart';
import 'package:flutter_project_2_3/pages/home_page.dart';
import 'package:flutter_project_2_3/pages/login_page.dart';
import 'package:flutter_project_2_3/pages/profile_page.dart';
import 'package:flutter_project_2_3/pages/splashscreen_page.dart';
import 'package:flutter_project_2_3/pages/widescreen/dashboard_widescreen.dart';
import 'package:flutter_project_2_3/pages/widescreen/history_widescreen.dart';
import 'package:flutter_project_2_3/pages/widescreen/home_widescreen.dart';
import 'package:flutter_project_2_3/pages/widescreen/login_widescreen.dart';
import 'package:flutter_project_2_3/routes/routes.dart';
import 'package:get/route_manager.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRouter.loginPage,
      page: () => LoginPage(),
      binding: TodoBinding(),
    ),
    GetPage(
      name: AppRouter.mainMenu,
      page: () => MainMenu(),
      binding: TodoBinding(),
    ),
    GetPage(name: AppRouter.home, page: () => HomePage()),
    GetPage(name: AppRouter.history, page: () => HistoryPage()),
    GetPage(
      name: AppRouter.profile,
      page: () => ProfilePage(),
      binding: TodoBinding(),
    ),
    GetPage(name: AppRouter.addTodo, page: () => AddTodoPage()),
    GetPage(
      name: AppRouter.splashScreen,
      page: () => SplashscreenPage(),
      binding: SplashscreenBinding(),
    ),
    GetPage(
      name: AppRouter.loginWideScreen,
      page: () => LoginWidescreenPage(),
      binding: TodoBinding(),
    ),
    GetPage(
      name: AppRouter.mainMenuWideScreen,
      page: () => MainMenuWidescreenPage(),
      binding: TodoBinding(),
    ),
    GetPage(
      name: AppRouter.homeWideScreen,
      page: () => HomeWidescreenPage(),
      binding: TodoBinding(),
    ),
    GetPage(
      name: AppRouter.historyWideScreen,
      page: () => HistoryWidescreenPage(),
      binding: TodoBinding(),
    ),
  ];
}