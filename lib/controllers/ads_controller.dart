import 'dart:io';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:image_picker/image_picker.dart';

class AdsController extends GetxController {
  final SupabaseClient _supabase = Supabase.instance.client;
  final ImagePicker _picker = ImagePicker();

  // 🔄 حالات عامة
  final RxBool isLoading = false.obs;
  final RxInt currentIndex = 0.obs;

  // 📦 البيانات
  final RxList<Map<String, dynamic>> allAds = <Map<String, dynamic>>[].obs;
  final RxList<Map<String, dynamic>> myAds = <Map<String, dynamic>>[].obs;

  // 📸 الصور
  final RxList<File> pickedImages = <File>[].obs;
  final RxInt mainImageIndex = 0.obs;
  // 🆔 المستخدم الحالي
  String? get currentUserId => _supabase.auth.currentUser?.id;

  // 🚀 init
  @override
  void onInit() {
    super.onInit();
    fetchAllAds();
    fetchMyAds();
  }
  // 🧭 تغيير التبويب
  void changeIndex(int index) {
    currentIndex.value = index;
  }

  // 📸 اختيار صور

  Future<void> pickImages() async {
    final images = await _picker.pickMultiImage(imageQuality: 80);
    if (images.isNotEmpty) {
      pickedImages.value = images.map((e) => File(e.path)).toList();
      mainImageIndex.value = 0;
    }
  }
  // ⭐ تحديد صورة رئيسية
 
  void setMainImage(int index) {
    mainImageIndex.value = index;
  }

  // ➕ إنشاء إعلان مع صور
  Future<void> createAdWithImages({
    required String title,
    required String description,
    required String city,
    required double price,
  }) async {
    if (currentUserId == null) return;

    if (pickedImages.isEmpty) {
      Get.snackbar('تنبيه', 'يرجى اختيار صور للإعلان');
      return;
    }

    try {
      isLoading.value = true;

      // 1️⃣ إنشاء الإعلان
      final ad = await _supabase
          .from('ads')
          .insert({
            'title': title,
            'description': description,
            'city': city,
            'price': price,
            'user_id': currentUserId,
          })
          .select()
          .single();

      final String adId = ad['id'];

      // 2️⃣ رفع الصور
      for (int i = 0; i < pickedImages.length; i++) {
        final file = pickedImages[i];
        final path = 'ads/$adId/image_$i.jpg';

        await _supabase.storage.from('ads-images').upload(path, file);

        final imageUrl =
            _supabase.storage.from('ads-images').getPublicUrl(path);

        await _supabase.from('ad_images').insert({
          'ad_id': adId,
          'image_url': imageUrl,
          'is_main': i == mainImageIndex.value,
        });
      }

      // 3️⃣ تحديث البيانات
      await fetchAllAds();
      await fetchMyAds();

      // 4️⃣ تنظيف
      pickedImages.clear();
      mainImageIndex.value = 0;

      Get.snackbar('تم', 'تم نشر الإعلان بنجاح');
    } catch (e) {
      Get.snackbar('خطأ', 'فشل نشر الإعلان');
    } finally {
      isLoading.value = false;
    }
  }
  // 📌 جميع الإعلانات
  Future<void> fetchAllAds() async {
    try {
      final res = await _supabase
          .from('ads')
          .select('*, ad_images(*)')
          .order('created_at', ascending: false);

      allAds.value = List<Map<String, dynamic>>.from(res);
    } catch (_) {}
  }
  // 👤 إعلاناتي
  Future<void> fetchMyAds() async {
    if (currentUserId == null) return;

    try {
      final res = await _supabase
          .from('ads')
          .select('*, ad_images(*)')
          .eq('user_id', currentUserId!)
          .order('created_at', ascending: false);

      myAds.value = List<Map<String, dynamic>>.from(res);
    } catch (_) {}
  }
  // 🗑️ حذف إعلان (لصاحبه)
  Future<void> deleteAd(String adId) async {
    try {
      await _supabase.from('ads').delete().eq('id', adId);

      allAds.removeWhere((ad) => ad['id'] == adId);
      myAds.removeWhere((ad) => ad['id'] == adId);

      Get.snackbar('تم', 'تم حذف الإعلان');
    } catch (_) {
      Get.snackbar('خطأ', 'فشل حذف الإعلان');
    }
  }

  // 🔍 تفاصيل إعلان
  Future<Map<String, dynamic>?> getAdById(String adId) async {
    try {
      final res = await _supabase
          .from('ads')
          .select('*, ad_images(*)')
          .eq('id', adId)
          .single();

      return res;
    } catch (_) {
      return null;
    }
  }
}
