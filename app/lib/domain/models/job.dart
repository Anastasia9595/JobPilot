enum JobStatus {
  fresh('new', 'Neu'),
  saved('saved', 'Gemerkt'),
  dismissed('dismissed', 'Abgelehnt');

  const JobStatus(this.dbValue, this.label);

  /// The value stored in `jobs.status`.
  final String dbValue;
  final String label;

  static JobStatus fromDb(String value) {
    return JobStatus.values.firstWhere(
      (s) => s.dbValue == value,
      orElse: () => throw FormatException('Unknown job status: $value'),
    );
  }
}

/// A job suggestion collected by n8n for one person.
class Job {
  const Job({
    required this.id,
    required this.source,
    required this.externalUrl,
    required this.title,
    required this.status,
    this.company,
    this.location,
    this.description,
    this.score,
    this.scoreReason,
    this.travelMinutes,
  });

  factory Job.fromMap(Map<String, dynamic> map) {
    return Job(
      id: map['id'] as String,
      source: map['source'] as String,
      externalUrl: map['external_url'] as String,
      title: map['title'] as String,
      status: JobStatus.fromDb(map['status'] as String),
      company: map['company'] as String?,
      location: map['location'] as String?,
      description: map['description'] as String?,
      score: map['score'] as int?,
      scoreReason: map['score_reason'] as String?,
      travelMinutes: map['travel_minutes'] as int?,
    );
  }

  final String id;
  final String source;
  final String externalUrl;
  final String title;
  final JobStatus status;
  final String? company;
  final String? location;
  final String? description;

  /// Fit score from 0 to 100, set by n8n.
  final int? score;
  final String? scoreReason;
  final int? travelMinutes;

  Job copyWith({JobStatus? status}) {
    return Job(
      id: id,
      source: source,
      externalUrl: externalUrl,
      title: title,
      status: status ?? this.status,
      company: company,
      location: location,
      description: description,
      score: score,
      scoreReason: scoreReason,
      travelMinutes: travelMinutes,
    );
  }
}
