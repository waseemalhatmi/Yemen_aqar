import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/ads_controller.dart';

class AddAdView extends StatelessWidget {
  AddAdView({super.key});

  final AdsController controller = Get.find<AdsController>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EFFF),
     
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // =========================
            // 📸 اختيار الصور
            // =========================
            GestureDetector(
              onTap: controller.pickImages,
              child: Obx(() {
                if (controller.pickedImages.isEmpty) {
                  return _imagePlaceholder();
                }

                return SizedBox(
                  height: 140,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.pickedImages.length,
                    itemBuilder: (context, index) {
                      final File image = controller.pickedImages[index];
                      final bool isMain =
                          controller.mainImageIndex.value == index;

                      return GestureDetector(
                        onTap: () => controller.setMainImage(index),
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isMain
                                  ? Colors.deepPurple
                                  : Colors.transparent,
                              width: 3,
                            ),
                          ),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  image,
                                  width: 120,
                                  height: 140,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              if (isMain)
                                const Positioned(
                                  top: 6,
                                  right: 6,
                                  child: Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ),

            const SizedBox(height: 24),

            // =========================
            // 📝 الحقول
            // =========================
            _field(titleController, 'عنوان الإعلان'),
            _field(cityController, 'المدينة'),
            _field(
              priceController,
              'السعر',
              keyboardType: TextInputType.number,
            ),
            _field(
              descriptionController,
              'الوصف',
              maxLines: 4,
            ),

            const SizedBox(height: 30),

            // =========================
            // 🚀 زر النشر
            // =========================
            Obx(() {
              return SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () async {
                          await controller.createAdWithImages(
                            title: titleController.text,
                            description: descriptionController.text,
                            city: cityController.text,
                            price:
                                double.tryParse(priceController.text) ?? 0,
                           
                          );

                          // تنظيف الحقول بعد النشر
                          titleController.clear();
                          descriptionController.clear();
                          cityController.clear();
                          priceController.clear();
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Color.fromARGB(255, 100, 40, 128),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: controller.isLoading.value
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          'نشر الإعلان',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  // =========================
  // 🖼️ Placeholder الصور
  // =========================
  Widget _imagePlaceholder() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.deepPurple.shade200,
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.add_a_photo,
          size: 40,
          color: Colors.deepPurple,
        ),
      ),
    );
  }

  // =========================
  // 🧩 حقل إدخال
  // =========================
  Widget _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
