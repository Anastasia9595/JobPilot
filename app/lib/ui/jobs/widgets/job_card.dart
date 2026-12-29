import 'package:material_ui/material_ui.dart';

import '../../../domain/models/job.dart';
import '../../core/themes/app_colors.dart';
import '../../core/themes/app_spacing.dart';

class JobCard extends StatelessWidget {
  const JobCard({super.key, required this.job, required this.onChangeStatus});

  final Job job;
  final void Function(Job job, JobStatus status) onChangeStatus;

  String? get _subtitle {
    final parts = [job.company, job.location].whereType<String>().toList();
    return parts.isEmpty ? null : parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final subtitle = _subtitle;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Text(job.title, style: textTheme.labelLarge)),
                if (job.score != null) ...[
                  const SizedBox(width: AppSpacing.s),
                  Text(
                    'Passung ${job.score} %',
                    key: const Key('job-score'),
                    style: textTheme.bodySmall?.copyWith(color: AppColors.primary),
                  ),
                ],
              ],
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.xxs),
              Text(subtitle, style: textTheme.bodySmall),
            ],
            if (job.description != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                job.description!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
            ],
            const SizedBox(height: AppSpacing.s),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              children: _actions(),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _actions() {
    switch (job.status) {
      case JobStatus.fresh:
        return [
          FilledButton(
            key: Key('save-${job.id}'),
            onPressed: () => onChangeStatus(job, JobStatus.saved),
            child: const Text('Merken'),
          ),
          TextButton(
            key: Key('dismiss-${job.id}'),
            onPressed: () => onChangeStatus(job, JobStatus.dismissed),
            child: const Text('Ablehnen'),
          ),
        ];
      case JobStatus.saved:
        return [
          TextButton(
            key: Key('dismiss-${job.id}'),
            onPressed: () => onChangeStatus(job, JobStatus.dismissed),
            child: const Text('Ablehnen'),
          ),
        ];
      case JobStatus.dismissed:
        return [
          OutlinedButton(
            key: Key('restore-${job.id}'),
            onPressed: () => onChangeStatus(job, JobStatus.fresh),
            child: const Text('Wiederherstellen'),
          ),
        ];
    }
  }
}
