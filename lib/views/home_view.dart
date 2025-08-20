import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/nav_controllers.dart';
import 'package:flutter_application_1/views/profile_View.dart';
import 'package:get/get.dart';
import '../widgets/custom_bottom_nav.dart';
import 'calculator_view.dart';
import 'football_view.dart';

class HomeView extends StatelessWidget {
  final NavController controller = Get.put(NavController());

  final List<Widget> pages = [
    const CalculatorView(),
    FootballView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bottom Nav with GetX")),
      body: Obx(() => pages[controller.selectedIndex.value]),
      bottomNavigationBar: CustomBottomNav(),
    );
  }
}
