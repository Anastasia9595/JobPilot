import 'package:supabase_flutter/supabase_flutter.dart';

/// The only class that reads and writes the `jobs` table.
/// Row Level Security limits every query to the signed-in person's rows.
class JobsService {
  JobsService(this._client);

  final SupabaseClient _client;

  Future<List<Map<String, dynamic>>> fetchJobs() async {
    final rows = await _client
        .from('jobs')
        .select()
        .order('score', ascending: false, nullsFirst: false)
        .order('created_at', ascending: false);
    return List<Map<String, dynamic>>.from(rows);
  }

  Future<void> updateStatus(String id, String status) async {
    await _client.from('jobs').update({'status': status}).eq('id', id);
  }
}
