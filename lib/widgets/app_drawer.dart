import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../theme/app_colors.dart';
import '../home/home_view.dart';
import '../views/auth/login_view.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Drawer(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40),
            decoration: const BoxDecoration(
              color: AppColors.primary,
            ),
            child: Column(
              children: const [
                CircleAvatar(
                  radius: 38,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.apartment,
                    size: 40,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'عقارات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // 📑 Items
          _drawerItem(
            icon: Icons.home,
            title: 'home',
            onTap: () {
              Get.back();
              Get.offAll(() => HomeView());
            },
          ),

          _drawerItem(
            icon: Icons.favorite,
            title: 'favorites',
            onTap: () {
              Get.back();
              Get.find<AuthController>();
            },
          ),

          _drawerItem(
            icon: Icons.language,
            title: 'تغير اللغة  ',
            onTap: () {
              final locale = Get.locale?.languageCode == 'ar'
                  ? const Locale('en')
                  : const Locale('ar');
              Get.updateLocale(locale);
            },
          ),

          const Divider(),
          // 🚪 Logout
          _drawerItem(
            icon: Icons.logout,
            title: 'logout ',
            color: Colors.red,
            onTap: () async {
              await authController.logout();
              Get.offAll(() => LoginView());
            },
          ),
        ],
      ),
    );
  }

  // 📌 Drawer Item Widget
  Widget _drawerItem({
    required IconData icon,
    required String title,
    Color color = Colors.black,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          color: color,
          fontSize: 16,
        ),
      ),
      onTap: onTap,
    );
  }
}
