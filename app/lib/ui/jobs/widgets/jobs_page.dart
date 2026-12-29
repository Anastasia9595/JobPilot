import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/job.dart';
import '../../core/themes/app_colors.dart';
import '../../core/themes/app_icon_size.dart';
import '../../core/themes/app_spacing.dart';
import '../../core/ui/app_icon.dart';
import '../../core/ui/app_icons.dart';
import '../view_models/jobs_view_model.dart';
import 'job_card.dart';

class JobsPage extends ConsumerWidget {
  const JobsPage({super.key});

  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    Job job,
    JobStatus status,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final saved =
        await ref.read(jobsViewModelProvider.notifier).setStatus(job, status);
    if (!saved) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Das hat nicht geklappt. Versuche es noch einmal.')),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final filter = ref.watch(jobFilterProvider);
    final jobs = ref.watch(jobsViewModelProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Jobs', style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.s),
            SegmentedButton<JobStatus>(
              segments: [
                for (final status in JobStatus.values)
                  ButtonSegment(value: status, label: Text(status.label)),
              ],
              selected: {filter},
              showSelectedIcon: false,
              onSelectionChanged: (selection) =>
                  ref.read(jobFilterProvider.notifier).select(selection.first),
            ),
            const SizedBox(height: AppSpacing.s),
            Expanded(
              child: jobs.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => _Message(
                  text: 'Die Jobs konnten nicht geladen werden.',
                  actionLabel: 'Erneut versuchen',
                  onAction: () => ref.read(jobsViewModelProvider.notifier).reload(),
                ),
                data: (all) {
                  final shown = all.where((j) => j.status == filter).toList();
                  if (shown.isEmpty) {
                    return _Message(
                      text: 'Hier ist noch nichts: ${filter.label.toLowerCase()}',
                      actionLabel: 'Aktualisieren',
                      onAction: () =>
                          ref.read(jobsViewModelProvider.notifier).reload(),
                    );
                  }
                  return ListView.separated(
                    itemCount: shown.length,
                    separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s),
                    itemBuilder: (context, i) => JobCard(
                      job: shown[i],
                      onChangeStatus: (job, status) =>
                          _change(context, ref, job, status),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Empty or error state: picture, text, one action (app-wide rule).
class _Message extends StatelessWidget {
  const _Message({
    required this.text,
    required this.actionLabel,
    required this.onAction,
  });

  final String text;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            AppIcons.briefcaseOutline,
            size: AppIconSize.xl,
            color: AppColors.primary,
          ),
          const SizedBox(height: AppSpacing.s),
          Text(text, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.s),
          OutlinedButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    );
  }
}
