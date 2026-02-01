import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// 🔧 Services
import 'services/supabase_service.dart';

// 🎨 Theme & Translations
import 'theme/app_theme.dart';
import 'translations/translations.dart';

// 🧠 Controllers
import 'controllers/auth_controller.dart';
import 'controllers/ads_controller.dart';
import 'controllers/favorites_controller.dart';

// 📱 Views
import 'views/auth/login_view.dart';
import '../home/home_view.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ تهيئة Supabase (مركزي)
  await SupabaseService.initialize();

  // ✅ حقن Controllers (مرة واحدة فقط)
  Get.put(AuthController(), permanent: true);
  Get.put(AdsController(), permanent: true);
  Get.put(FavoritesController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      // 🏷️ اسم التطبيق
      title: 'Yemen Real Estate',

      // 🎨 الثيم
      theme: AppTheme.lightTheme,

      // 🌍 الترجمة
      translations: AppTranslations(),
      locale: const Locale('ar'), // افتراضي عربي
      fallbackLocale: const Locale('en'),

      // 🚦 Root
      home: const Root(),
    );
  }
}

/// 🔁 يحدد الصفحة حسب حالة تسجيل الدخول
class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    // ✅ لو المستخدم مسجل دخول
    if (user != null) {
      return HomeView();
    }

    // ❌ غير مسجل
    return LoginView();
  }
}