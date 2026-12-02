import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static Future<void> initialize() async {
    const url = String.fromEnvironment('SUPABASE_URL');
    const key = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

    print('URL terisi: ${url.isNotEmpty}');
    print('API Key terisi: ${key.isNotEmpty}');

    await Supabase.initialize(url: url, publishableKey: key);
  }

  static SupabaseClient get client => Supabase.instance.client;
}
