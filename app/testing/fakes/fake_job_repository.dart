import 'package:jobpilot/data/repositories/job_repository.dart';
import 'package:jobpilot/domain/models/job.dart';

/// In-memory JobRepository for tests.
class FakeJobRepository implements JobRepository {
  FakeJobRepository(this.jobs);

  List<Job> jobs;

  /// Set to make the next call fail.
  Exception? failWith;

  final List<String> calls = [];

  @override
  Future<List<Job>> getJobs() async {
    calls.add('getJobs');
    if (failWith != null) throw failWith!;
    return List.of(jobs);
  }

  @override
  Future<void> setStatus(String id, JobStatus status) async {
    calls.add('setStatus:$id:${status.dbValue}');
    if (failWith != null) throw failWith!;
    jobs = [
      for (final job in jobs) job.id == id ? job.copyWith(status: status) : job,
    ];
  }
}

Job fakeJob(
  String id, {
  JobStatus status = JobStatus.fresh,
  String? company = 'Acme GmbH',
  String? location = 'Kassel',
  int? score = 80,
}) {
  return Job(
    id: id,
    source: 'test',
    externalUrl: 'https://example.com/$id',
    title: 'Flutter Developer $id',
    status: status,
    company: company,
    location: location,
    description: 'Du baust die App.',
    score: score,
  );
}
