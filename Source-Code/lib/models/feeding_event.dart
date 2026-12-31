import 'model_validation.dart';

enum FeedingStatus { upcoming, liveSoon, completed }

/// Represents a keeper-posted feeding or enrichment event.
class FeedingEvent {
  FeedingEvent({
    required this.id,
    required this.exhibitId,
    required this.title,
    required this.keeperName,
    required this.timeLabel,
    required this.zone,
    required this.status,
    required this.notes,
    this.isSimulated = true,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireStableId(exhibitId, fieldName: 'exhibitId');
    ModelValidation.requireNonEmpty(title, 'title');
    ModelValidation.requireNonEmpty(keeperName, 'keeperName');
    ModelValidation.requireNonEmpty(timeLabel, 'timeLabel');
    ModelValidation.requireNonEmpty(zone, 'zone');
    ModelValidation.requireNonEmpty(notes, 'notes');
  }

  final String id;
  final String exhibitId;
  final String title;
  final String keeperName;
  final String timeLabel;
  final String zone;
  final FeedingStatus status;
  final String notes;
  final bool isSimulated;

  Map<String, dynamic> toJson() => {
        'id': id,
        'exhibitId': exhibitId,
        'title': title,
        'keeperName': keeperName,
        'timeLabel': timeLabel,
        'zone': zone,
        'status': status.name,
        'notes': notes,
        'isSimulated': isSimulated,
      };

  factory FeedingEvent.fromJson(Map<String, dynamic> json) => FeedingEvent(
        id: json['id'] as String,
        exhibitId: json['exhibitId'] as String,
        title: json['title'] as String,
        keeperName: json['keeperName'] as String,
        timeLabel: json['timeLabel'] as String,
        zone: json['zone'] as String,
        status: FeedingStatus.values.byName(json['status'] as String),
        notes: json['notes'] as String,
        isSimulated: json['isSimulated'] as bool? ?? true,
      );
}
