import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/favorites_controller.dart';
import '../../widgets/ad_card.dart';
import '../views/ad_details/ad_details_view.dart';
import '../../theme/app_colors.dart';
import '../../widgets/loading_widget.dart';


class FavoritesView extends StatelessWidget {
  FavoritesView({super.key});

  final FavoritesController controller = Get.find<FavoritesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: AppColors.background,
      
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }

        if (controller.favorites.isEmpty) {
          return _emptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final ad = controller.favorites[index];
            final adId = ad['id'].toString();

            return AdCard(
              ad: ad,
              isFavorite: true,
              onTap: () {
                Get.to(
                  () => AdDetailsView(adId: adId),
                );
              },
              onFavoriteTap: () {
                controller.toggleFavorite(adId);
              },
            );
          },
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
            Icons.favorite_border,
            size: 80,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            'no_favorites'.tr,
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