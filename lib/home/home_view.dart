import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/ads_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_drawer.dart';

import 'all_ads_view.dart';
import 'my_ads_view.dart';
import 'add_ad_view.dart';
import 'favorites_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final AdsController adsController = Get.put(AdsController());

  final List<Widget> pages = [
     AllAdsView(),
     MyAdsView(),
    AddAdView(),
     FavoritesView(),
  ];

  final List<String> titles = [
    'الإعلانات',
    'إعلاناتي',
    'إضافة إعلان',
    'المفضلة',
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        backgroundColor: AppColors.background,

        // ======================
        // 🧭 AppBar
        // ======================
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          title: Text(
            titles[adsController.currentIndex.value],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),

        // ======================
        // 📂 Drawer
        // ======================
        drawer: const AppDrawer(),

        // ======================
        // 📄 Body
        // ======================
        body: pages[adsController.currentIndex.value],

        // ✅ BottomNavigationBar مترجم 100%
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: adsController.currentIndex.value,
          onTap: adsController.changeIndex,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: 'home'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.add),
              label: 'add_ad'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person),
              label: 'my_ads'.tr,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.favorite),
              label: 'favorites'.tr,
            ),
          ],
        ),
      );
    });
  }
}