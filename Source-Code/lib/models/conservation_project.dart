import 'model_validation.dart';

/// Represents a conservation project visitors can learn about or support.
class ConservationProject {
  ConservationProject({
    required this.id,
    required this.title,
    required this.partnerName,
    required this.summary,
    required this.officialUrl,
    this.isPlaceholderUrl = true,
    this.isSimulated = true,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireNonEmpty(title, 'title');
    ModelValidation.requireNonEmpty(partnerName, 'partnerName');
    ModelValidation.requireNonEmpty(summary, 'summary');
    ModelValidation.requireNonEmpty(officialUrl, 'officialUrl');
    if (!officialUrl.startsWith('https://')) {
      throw ArgumentError.value(
        officialUrl,
        'officialUrl',
        'Official donation/project URL must use https://.',
      );
    }
  }

  final String id;
  final String title;
  final String partnerName;
  final String summary;
  final String officialUrl;
  final bool isPlaceholderUrl;
  final bool isSimulated;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'partnerName': partnerName,
        'summary': summary,
        'officialUrl': officialUrl,
        'isPlaceholderUrl': isPlaceholderUrl,
        'isSimulated': isSimulated,
      };

  factory ConservationProject.fromJson(Map<String, dynamic> json) =>
      ConservationProject(
        id: json['id'] as String,
        title: json['title'] as String,
        partnerName: json['partnerName'] as String,
        summary: json['summary'] as String,
        officialUrl: json['officialUrl'] as String,
        isPlaceholderUrl: json['isPlaceholderUrl'] as bool? ?? true,
        isSimulated: json['isSimulated'] as bool? ?? true,
      );
}
