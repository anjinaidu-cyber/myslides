import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  // TODO: Replace with your actual Supabase URL and anon key
  static const String supabaseUrl = 'https://xqcmfghxoiymozsmnylx.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InhxY21mZ2h4b2l5bW96c21ueWx4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjUyOTA0MjksImV4cCI6MjA4MDg2NjQyOX0.Gjo5UAxUSfi2cbleznsx5Nu1dU7vQVy31SN_MjmLdlk';

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;
}
