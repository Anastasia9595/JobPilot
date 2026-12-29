import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/models/job.dart';
import '../services/jobs_service.dart';

abstract class JobRepository {
  Future<List<Job>> getJobs();

  Future<void> setStatus(String id, JobStatus status);
}

class SupabaseJobRepository implements JobRepository {
  SupabaseJobRepository(this._service);

  final JobsService _service;

  @override
  Future<List<Job>> getJobs() async {
    final rows = await _service.fetchJobs();
    return rows.map(Job.fromMap).toList();
  }

  @override
  Future<void> setStatus(String id, JobStatus status) =>
      _service.updateStatus(id, status.dbValue);
}

/// Tests override this provider with a fake.
final jobRepositoryProvider = Provider<JobRepository>((ref) {
  return SupabaseJobRepository(JobsService(Supabase.instance.client));
});
