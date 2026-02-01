import 'package:flutter/material.dart';

class AppColors {
  AppColors._(); // منع إنشاء كائن من الكلاس

  // 🎨 اللون الأساسي (بنفسجي احترافي)
  static const Color primary = Color.fromARGB(255, 100, 40, 128);

  // 🎨 درجات بنفسجي مساعدة
  static const Color primaryLight = Color(0xFFD1C4E9);
  static const Color primaryDark = Color(0xFF512DA8);

  // 🎨 خلفيات
  static const Color background = Color(0xFFF3EFFF);
  static const Color card = Color(0xFFFFFFFF);

  // 🎨 نصوص
  static const Color textPrimary = Color(0xFF1C1C1C);
  static const Color textSecondary = Color(0xFF6E6E6E);
  static const Color textWhite = Colors.white;

  // 🎨 حدود وحقول
  static const Color border = Color(0xFFE0E0E0);
  static const Color inputFill = Color(0xFFF9F7FF);

  // 🎨 حالات
  static const Color success = Color(0xFF4CAF50);
  static const Color error = Color(0xFFF44336);
  static const Color warning = Color(0xFFFF9800);
  static const Color info = Color(0xFF2196F3);

  // 🎨 أيقونات
  static const Color icon = Color(0xFF7C4DFF);
  static const Color iconInactive = Color(0xFFBDBDBD);

  // 🎨 Divider
  static const Color divider = Color.fromARGB(255, 255, 255, 255);
}