import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/nav_controllers.dart';
import 'package:get/get.dart';

class CustomBottomNav extends StatelessWidget {
  final NavController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => BottomNavigationBar(
        currentIndex: controller.selectedIndex.value,
        onTap: controller.changeTab,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "Calc"),
          BottomNavigationBarItem(
            icon: Icon(Icons.sports_soccer),
            label: "Players",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
