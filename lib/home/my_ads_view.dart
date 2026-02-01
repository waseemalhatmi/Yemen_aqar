import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/ads_controller.dart';
import '../../theme/app_colors.dart';
import '../views/ad_details/ad_details_view.dart';

class MyAdsView extends StatelessWidget {
  MyAdsView({super.key});

  final AdsController controller = Get.find<AdsController>();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.myAds.isEmpty) {
        return const Center(
          child: Text(
            'لا توجد إعلانات خاصة بك',
            style: TextStyle(fontSize: 16),
          ),
        );
      }

      return ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: controller.myAds.length,
        itemBuilder: (context, index) {
          final ad = controller.myAds[index];

          String? imageUrl;
          if (ad['ad_images'] != null && ad['ad_images'].isNotEmpty) {
            final images = List<Map<String, dynamic>>.from(ad['ad_images']);
            final main = images.firstWhere(
              (e) => e['is_main'] == true,
              orElse: () => images.first,
            );
            imageUrl = main['image_url'];
          }

          return GestureDetector(
            onTap: () {
              Get.to(
                () => AdDetailsView(adId: ad['id']),
              );
            },
            child: Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🖼️ الصورة
                  if (imageUrl != null)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.network(
                        imageUrl,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🏷️ العنوان
                        Text(
                          ad['title'] ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // 📍 المدينة
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              ad['city'] ?? '',
                              style:
                                  const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // 💰 السعر
                        Text(
                          '${ad['price']}',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // 🗑️ حذف
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                              size: 20,
                            ),
                            label: const Text(
                              'حذف',
                              style: TextStyle(color: Colors.red),
                            ),
                            onPressed: () async {
                              await controller.deleteAd(ad['id']);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}