import 'package:flutter/material.dart';
import 'package:flutter_project_2_3/pages/history_page.dart';
import 'package:flutter_project_2_3/pages/home_page.dart';
import 'package:flutter_project_2_3/pages/profile_page.dart';
import 'package:get/get.dart';


class BottomNavController extends GetxController {
  final currentIndex = 0.obs;
  void changePageIndex(int i) => currentIndex.value = i;

  var isMobile = true.obs;

  void updateScreen(BoxConstraints constraints) {
    isMobile.value = constraints.maxWidth < 600;
  }

  final pages = [HomePage(), HistoryPage(), ProfilePage()];
  final pagesTitle = ['Home Page', 'History Page', 'Profile Page'];
}