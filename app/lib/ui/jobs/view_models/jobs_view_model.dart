import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/job_repository.dart';
import '../../../domain/models/job.dart';

/// Which status tab is selected on the jobs page.
class JobFilter extends Notifier<JobStatus> {
  @override
  JobStatus build() => JobStatus.fresh;

  void select(JobStatus status) => state = status;
}

final jobFilterProvider =
    NotifierProvider<JobFilter, JobStatus>(JobFilter.new);

class JobsViewModel extends AsyncNotifier<List<Job>> {
  @override
  Future<List<Job>> build() => ref.read(jobRepositoryProvider).getJobs();

  Future<void> reload() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(jobRepositoryProvider).getJobs(),
    );
  }

  /// Returns true when the change was saved.
  Future<bool> setStatus(Job job, JobStatus status) async {
    try {
      await ref.read(jobRepositoryProvider).setStatus(job.id, status);
    } on Exception {
      return false;
    }
    final current = state.value ?? const <Job>[];
    state = AsyncData([
      for (final j in current) j.id == job.id ? j.copyWith(status: status) : j,
    ]);
    return true;
  }
}

final jobsViewModelProvider =
    AsyncNotifierProvider<JobsViewModel, List<Job>>(JobsViewModel.new);
