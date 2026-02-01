import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: 'https://bzctjrryyaeycuouemax.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJ6Y3RqcnJ5eWFleWN1b3VlbWF4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk4NjcxMDMsImV4cCI6MjA4NTQ0MzEwM30.asKjO_gMqhK8VmXnFbofdQbiEHFcGRU778qgqE6SaMs',
    );
  }

  /// ✨ اختصار للوصول للـ client
  static SupabaseClient get client => Supabase.instance.client;
}