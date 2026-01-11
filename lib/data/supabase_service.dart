import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final _client = Supabase.instance.client;

  /// Fetch XP & Streak
  Future<Map<String, int>> fetchUserStats() async {
    final data = await _client
        .from('user_stats')
        .select()
        .limit(1)
        .single();

    return {
      'xp': data['xp'] ?? 0,
      'streak': data['streak'] ?? 0,
    };
  }

  /// Fetch recent notebooks
  Future<List<Map<String, dynamic>>> fetchNotebooks({required int limit}) async {
    final res = await _client
    .from('notebooks')
    .select()
    .order('id', ascending: false);
    return List<Map<String, dynamic>>.from(res);
  }

  /// Fetch recent todos
  Future<List<Map<String, dynamic>>> fetchTodos() async {
    return await _client
        .from('todos')
        .select()
        .order('created_at', ascending: false)
        .limit(3);
  }

  /// Fetch recent moods
  Future<List<Map<String, dynamic>>> fetchMoods() async {
    return await _client
        .from('moods')
        .select()
        .order('created_at', ascending: false)
        .limit(3);
  }
}

