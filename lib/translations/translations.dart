import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        // =========================
        // 🇸🇦 العربية
        // =========================
        'ar': {
          // 🔤 عام
          'app_name': 'عقارات اليمن',
          'loading': 'جاري التحميل...',
          'save': 'حفظ',
          'delete': 'حذف',
          'cancel': 'إلغاء',
          'confirm': 'تأكيد',
          'no_data': 'لا توجد بيانات',

          // 🔐 المصادقة
          'login': 'تسجيل الدخول',
          'register': 'إنشاء حساب',
          'logout': 'تسجيل الخروج',
          'email': 'البريد الإلكتروني',
          'password': 'كلمة المرور',
          'name': 'الاسم الكامل',
          'have_account': 'لديك حساب؟',
          'no_account': 'ليس لديك حساب؟',
          'login_subtitle': 'سجّل الدخول للمتابعة',
          'register_subtitle': 'أنشئ حسابك وابدأ الآن',

          // 🏠 الرئيسية
          'home': 'الرئيسية',
          'welcome': 'مرحبًا بك 👋',
          'all_ads': 'جميع الإعلانات',
          'my_ads': 'إعلاناتي',
          'add_ad': 'إضافة إعلان',
          'favorites': 'المفضلة',

          // 📢 الإعلان
          'ad_title': 'عنوان الإعلان',
          'ad_description': 'الوصف',
          'ad_price': 'السعر',
          'ad_city': 'المدينة',
          'publish_ad': 'نشر الإعلان',
          'ad_details': 'تفاصيل الإعلان',
          'no_ads': 'لا توجد إعلانات',

          // ❤️ المفضلة
          'add_favorite': 'إضافة إلى المفضلة',
          'remove_favorite': 'إزالة من المفضلة',
          'no_favorites': 'لا توجد إعلانات مفضلة',

          // 📸 الصور
          'add_images': 'إضافة صور',
          'select_main_image': 'اختر صورة رئيسية',

          // ⚠️ رسائل
          'error': 'خطأ',
          'success': 'تم بنجاح',
          'required_fields': 'يرجى تعبئة جميع الحقول',
          'login_failed': 'بيانات الدخول غير صحيحة',
          'register_success': 'تم إنشاء الحساب بنجاح',
          'ad_added': 'تم نشر الإعلان بنجاح',
          'ad_deleted': 'تم حذف الإعلان',
          
        },

        // =========================
        // 🇺🇸 English
        // =========================
        'en': {
          // 🔤 General
          'app_name': 'Yemen Real Estate',
          'loading': 'Loading...',
          'save': 'Save',
          'delete': 'Delete',
          'cancel': 'Cancel',
          'confirm': 'Confirm',
          'no_data': 'No data found',

          // 🔐 Auth
          'login': 'Login',
          'register': 'Register',
          'logout': 'Logout',
          'email': 'Email',
          'password': 'Password',
          'name': 'Full Name',
          'have_account': 'Already have an account?',
          'no_account': 'Don’t have an account?',
          'login_subtitle': 'Login to continue',
          'register_subtitle': 'Create your account',

          // 🏠 Home
          'home': 'Home',
          'welcome': 'Welcome 👋',
          'all_ads': 'All Ads',
          'my_ads': 'My Ads',
          'add_ad': 'Add Ad',
          'favorites': 'Favorites',

          // 📢 Ad
          'ad_title': 'Ad Title',
          'ad_description': 'Description',
          'ad_price': 'Price',
          'ad_city': 'City',
          'publish_ad': 'Publish Ad',
          'ad_details': 'Ad Details',
          'no_ads': 'No ads found',

          // ❤️ Favorites
          'add_favorite': 'Add to favorites',
          'remove_favorite': 'Remove from favorites',
          'no_favorites': 'No favorite ads',

          // 📸 Images
          'add_images': 'Add Images',
          'select_main_image': 'Select main image',

          // ⚠️ Messages
          'error': 'Error',
          'success': 'Success',
          'required_fields': 'Please fill all fields',
          'login_failed': 'Invalid email or password',
          'register_success': 'Account created successfully',
          'ad_added': 'Ad published successfully',
          'ad_deleted': 'Ad deleted successfully',
          

        },
      };
}