import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

/// Handles CRUD for notebooks in Supabase
class NotebookCloudService {
  static Future<List<Map<String, dynamic>>> getAll() async {
    final response = await supabase
        .from('notebooks')
        .select()
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(response);
  }

  static Future<void> insert(String title, int color) async {
    await supabase.from('notebooks').insert({
      'title': title,
      'color': color,
    });
  }
}
