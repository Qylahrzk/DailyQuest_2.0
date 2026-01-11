import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

/// Handles CRUD for notes in Supabase
class NoteCloudService {
  static Future<List<Map<String, dynamic>>> getAllNotes(int notebookId) async {
    final response = await supabase
        .from('notes')
        .select()
        .eq('notebook_id', notebookId)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  static Future<void> insertNote(
    int notebookId,
    String content,
    String createdAt,
  ) async {
    await supabase.from('notes').insert({
      'notebook_id': notebookId,
      'content': content,
      'created_at': createdAt,
    });
  }

  static Future<void> deleteNote(int id) async {
    await supabase.from('notes').delete().eq('id', id);
  }
}
