import 'package:e_commerce_app_ui/controllers/custom_bottom_navbar.dart';
import 'package:e_commerce_app_ui/controllers/navigation_controller.dart';
import 'package:e_commerce_app_ui/controllers/theme_controller.dart';
import 'package:e_commerce_app_ui/view/account_screen.dart';
import 'package:e_commerce_app_ui/view/home_screen.dart';
import 'package:e_commerce_app_ui/view/shopping_screen.dart';
import 'package:e_commerce_app_ui/view/wistlist_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NavigationController navigationController = Get.find<NavigationController>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GetBuilder<ThemeController>(
      builder: (themeController) => Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: AnimatedSwitcher(
          duration: Duration(milliseconds: 200),
          child: Obx(
            () => IndexedStack(
              key: ValueKey(navigationController.currentIndex.value),
              index: navigationController.currentIndex.value,
              children: [
                HomeScreen(),
                ShoppingScreen(),
                WistlistScreen(),
                AccountScreen(),
              ]
            ),
          ),
        ),
        bottomNavigationBar: CustomBottomNavbar()

      ),
    );
  }
}
