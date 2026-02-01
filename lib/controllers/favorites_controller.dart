import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FavoritesController extends GetxController {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// 🔄 حالة التحميل
  final RxBool isLoading = false.obs;

  /// ❤️ الإعلانات المفضلة (Ads مباشرة)
  final RxList<Map<String, dynamic>> favorites = <Map<String, dynamic>>[].obs;

  /// 🆔 المستخدم الحالي
  String? get currentUserId => _supabase.auth.currentUser?.id;

  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }

  // =========================
  // ❤️ جلب المفضلات
  // =========================
  Future<void> fetchFavorites() async {
    if (currentUserId == null) return;

    try {
      isLoading.value = true;

      final response = await _supabase
          .from('favorites')
          .select('''
            ads (
              id,
              title,
              description,
              price,
              city,
              ad_images (
                image_url,
                is_main
              )
            )
          ''')
          .eq('user_id', currentUserId!)
          .order('created_at', ascending: false);

      /// نحولها لقائمة إعلانات مباشرة
      favorites.value = response
          .map<Map<String, dynamic>>((e) => e['ads'])
          .toList();
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تحميل المفضلات');
    } finally {
      isLoading.value = false;
    }
  }

  // =========================
  // ❤️ هل الإعلان مفضل؟
  // =========================
  bool isFavorite(String adId) {
    return favorites.any((ad) => ad['id'] == adId);
  }

  // =========================
  // 🔁 إضافة / إزالة مفضلة
  // =========================
  Future<void> toggleFavorite(String adId) async {
    if (currentUserId == null) return;

    try {
      final exists = await _supabase
          .from('favorites')
          .select()
          .eq('user_id', currentUserId!)
          .eq('ad_id', adId)
          .maybeSingle();

      if (exists != null) {
        // ❌ إزالة
        await _supabase
            .from('favorites')
            .delete()
            .eq('user_id', currentUserId!)
            .eq('ad_id', adId);

        favorites.removeWhere((ad) => ad['id'] == adId);
      } else {
        // ✅ إضافة
        await _supabase.from('favorites').insert({
          'user_id': currentUserId!,
          'ad_id': adId,
        });

        await fetchFavorites();
      }
    } catch (e) {
      Get.snackbar('خطأ', 'فشل تحديث المفضلة');
    }
  }
}