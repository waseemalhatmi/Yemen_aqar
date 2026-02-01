import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// 🔄 حالة التحميل
  final RxBool isLoading = false.obs;

  /// 👤 المستخدم الحالي
  User? get currentUser => _supabase.auth.currentUser;

  /// ✅ هل المستخدم مسجل دخول
  bool get isLoggedIn => currentUser != null;

  // =========================
  // 🔐 تسجيل الدخول
  // =========================
  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('تنبيه', 'يرجى إدخال البريد وكلمة المرور');
      return;
    }

    try {
      isLoading.value = true;

      final response = await _supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password.trim(),
      );

      if (response.user != null) {
        Get.snackbar('تم', 'تم تسجيل الدخول بنجاح');
      }
    } on AuthException catch (e) {
      Get.snackbar('خطأ', e.message);
    } catch (_) {
      Get.snackbar('خطأ', 'حدث خطأ غير متوقع');
    } finally {
      isLoading.value = false;
    }
  }

  // =========================
  // 🆕 إنشاء حساب
  // =========================
  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar('تنبيه', 'يرجى تعبئة جميع الحقول');
      return;
    }

    try {
      isLoading.value = true;

      await _supabase.auth.signUp(
        email: email.trim(),
        password: password.trim(),
        data: {
          'name': name.trim(),
        },
      );

      Get.snackbar(
        'تم',
        'تم إنشاء الحساب بنجاح، يمكنك تسجيل الدخول الآن',
      );
    } on AuthException catch (e) {
      Get.snackbar('خطأ', e.message);
    } catch (_) {
      Get.snackbar('خطأ', 'فشل إنشاء الحساب');
    } finally {
      isLoading.value = false;
    }
  }

  // =========================
  // 🔓 تسجيل الخروج
  // =========================
  Future<void> logout() async {
    try {
      await _supabase.auth.signOut();
      Get.snackbar('تم', 'تم تسجيل الخروج');
    } catch (_) {
      Get.snackbar('خطأ', 'فشل تسجيل الخروج');
    }
  }

  // =========================
  // 👤 اسم المستخدم
  // =========================
  String get userName {
    final data = currentUser?.userMetadata;
    if (data == null) return '';
    return data['name'] ?? '';
  }

  // =========================
  // 📧 بريد المستخدم
  // =========================
  String get userEmail => currentUser?.email ?? '';
}
