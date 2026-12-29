import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/domain/models/job.dart';

void main() {
  test('Job.fromMap reads a database row', () {
    final job = Job.fromMap({
      'id': 'j1',
      'source': 'stepstone',
      'external_url': 'https://example.com/1',
      'title': 'Flutter Developer',
      'status': 'saved',
      'company': null,
      'score': 72,
    });
    expect(job.status, JobStatus.saved);
    expect(job.company, isNull);
    expect(job.score, 72);
  });

  test('unknown status values are rejected', () {
    expect(() => JobStatus.fromDb('archived'), throwsFormatException);
  });

  test('db values match the check constraint in the migration', () {
    expect(JobStatus.values.map((s) => s.dbValue), ['new', 'saved', 'dismissed']);
  });
}
