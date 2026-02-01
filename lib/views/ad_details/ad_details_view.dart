import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/ads_controller.dart';
import '../../controllers/favorites_controller.dart';
import '../../theme/app_colors.dart';

class AdDetailsView extends StatelessWidget {
  final String adId;

  AdDetailsView({super.key, required this.adId});

  final AdsController adsController = Get.find<AdsController>();
  final FavoritesController favController =
      Get.find<FavoritesController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFFF),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'تفاصيل الإعلان',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        actions: [
          Obx(() {
            final isFav = favController.isFavorite(adId);
            return IconButton(
              icon: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: Colors.white,
              ),
              onPressed: () => favController.toggleFavorite(adId),
            );
          }),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>?>(
        future: adsController.getAdById(adId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('لم يتم العثور على الإعلان'));
          }

          final ad = snapshot.data!;
          final images = List<Map<String, dynamic>>.from(ad['ad_images'] ?? []);

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🖼️ الصور
                _ImagesSlider(images),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🏷️ العنوان
                      Text(
                        ad['title'] ?? '',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // 📍 المدينة
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.grey,
                            size: 18,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            ad['city'] ?? '',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // 💰 السعر
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          '${ad['price']}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // 📝 الوصف
                      const Text(
                        'الوصف',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        ad['description'] ?? '',
                        style: const TextStyle(
                          fontSize: 14,
                          height: 1.6,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // 🗑️ حذف الإعلان (لصاحبه فقط)
                      if (adsController.currentUserId == ad['user_id'])
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.delete),
                            label: const Text('حذف الإعلان'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () async {
                              await adsController.deleteAd(adId);
                              Get.back();
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ===============================
// 🖼️ Slider الصور
// ===============================
class _ImagesSlider extends StatefulWidget {
  final List<Map<String, dynamic>> images;

  const _ImagesSlider(this.images);

  @override
  State<_ImagesSlider> createState() => _ImagesSliderState();
}

class _ImagesSliderState extends State<_ImagesSlider> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(
        height: 250,
        color: AppColors.primary.withOpacity(0.1),
        child: const Center(
          child: Icon(
            Icons.image,
            size: 60,
            color: AppColors.primary,
          ),
        ),
      );
    }

    return Stack(
      children: [
        SizedBox(
          height: 260,
          child: PageView.builder(
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => index = i),
            itemBuilder: (context, i) {
              return Image.network(
                widget.images[i]['image_url'],
                fit: BoxFit.cover,
                width: double.infinity,
              );
            },
          ),
        ),

        // 🔵 المؤشر
        Positioned(
          bottom: 12,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.images.length,
              (i) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: index == i ? 10 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: index == i
                      ? AppColors.primary
                      : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
