import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/ads_controller.dart';
import '../../controllers/favorites_controller.dart';
import '../../widgets/ad_card.dart';
import '../../widgets/loading_widget.dart';
import '../../widgets/app_drawer.dart';
import '../../theme/app_colors.dart';
import '../views/ad_details/ad_details_view.dart';

class AllAdsView extends StatelessWidget {
  AllAdsView({super.key});

  final AdsController adsController = Get.find<AdsController>();
  final FavoritesController favController = Get.find<FavoritesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      drawer: const AppDrawer(),
      
      body: Obx(() {
        if (adsController.isLoading.value) {
          return const LoadingWidget();
        }

        if (adsController.allAds.isEmpty) {
          return _emptyState();
        }

        return RefreshIndicator(
          onRefresh: () async {
            await adsController.fetchAllAds();
            await favController.fetchFavorites();
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: adsController.allAds.length,
            itemBuilder: (context, index) {
              final ad = adsController.allAds[index];

              return AdCard(
                ad: ad,
                isFavorite: favController.isFavorite(ad['id']),
                onTap: () {
                  Get.to(
                    () => AdDetailsView(adId: ad['id']),
                  );
                },
                onFavoriteTap: () {
                  favController.toggleFavorite(ad['id']);
                },
              );
            },
          ),
        );
      }),
    );
  }

  /// 🩶 Empty State
  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.home_outlined,
            size: 90,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'no_ads'.tr,
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}