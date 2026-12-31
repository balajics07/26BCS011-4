import 'model_validation.dart';

/// Represents an Animal-of-the-Day story with optional audio guide metadata.
class AnimalStory {
  AnimalStory({
    required this.id,
    required this.animalId,
    required this.title,
    required this.dateLabel,
    required this.summary,
    required this.chapters,
    required this.audioDurationSeconds,
    required this.transcript,
    this.isSimulated = true,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireStableId(animalId, fieldName: 'animalId');
    ModelValidation.requireNonEmpty(title, 'title');
    ModelValidation.requireNonEmpty(dateLabel, 'dateLabel');
    ModelValidation.requireNonEmpty(summary, 'summary');
    if (chapters.isEmpty) {
      throw ArgumentError.value(chapters, 'chapters', 'At least one chapter is required.');
    }
    ModelValidation.requireRange(audioDurationSeconds, 0, 3600, 'audioDurationSeconds');
    ModelValidation.requireNonEmpty(transcript, 'transcript');
  }

  final String id;
  final String animalId;
  final String title;
  final String dateLabel;
  final String summary;
  final List<String> chapters;
  final int audioDurationSeconds;
  final String transcript;
  final bool isSimulated;

  Map<String, dynamic> toJson() => {
        'id': id,
        'animalId': animalId,
        'title': title,
        'dateLabel': dateLabel,
        'summary': summary,
        'chapters': chapters,
        'audioDurationSeconds': audioDurationSeconds,
        'transcript': transcript,
        'isSimulated': isSimulated,
      };

  factory AnimalStory.fromJson(Map<String, dynamic> json) => AnimalStory(
        id: json['id'] as String,
        animalId: json['animalId'] as String,
        title: json['title'] as String,
        dateLabel: json['dateLabel'] as String,
        summary: json['summary'] as String,
        chapters: List<String>.from(json['chapters'] as List<dynamic>),
        audioDurationSeconds: json['audioDurationSeconds'] as int,
        transcript: json['transcript'] as String,
        isSimulated: json['isSimulated'] as bool? ?? true,
      );
}
