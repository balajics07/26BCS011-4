import 'model_validation.dart';

/// Represents a visitor's personal conservation pledge.
class ConservationPledge {
  ConservationPledge({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    this.isCompleted = false,
    this.isCustom = false,
    this.simulatedCommunityCount = 0,
    this.completedAtIso,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireNonEmpty(title, 'title');
    ModelValidation.requireNonEmpty(category, 'category');
    ModelValidation.requireNonEmpty(description, 'description');
    if (simulatedCommunityCount < 0) {
      throw ArgumentError.value(
        simulatedCommunityCount,
        'simulatedCommunityCount',
        'Community count cannot be negative.',
      );
    }
  }

  final String id;
  final String title;
  final String category;
  final String description;
  final bool isCompleted;
  final bool isCustom;
  final int simulatedCommunityCount;
  final String? completedAtIso;

  ConservationPledge copyWith({
    bool? isCompleted,
    String? completedAtIso,
  }) {
    return ConservationPledge(
      id: id,
      title: title,
      category: category,
      description: description,
      isCompleted: isCompleted ?? this.isCompleted,
      isCustom: isCustom,
      simulatedCommunityCount: simulatedCommunityCount,
      completedAtIso: completedAtIso ?? this.completedAtIso,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'description': description,
        'isCompleted': isCompleted,
        'isCustom': isCustom,
        'simulatedCommunityCount': simulatedCommunityCount,
        'completedAtIso': completedAtIso,
      };

  factory ConservationPledge.fromJson(Map<String, dynamic> json) =>
      ConservationPledge(
        id: json['id'] as String,
        title: json['title'] as String,
        category: json['category'] as String,
        description: json['description'] as String,
        isCompleted: json['isCompleted'] as bool? ?? false,
        isCustom: json['isCustom'] as bool? ?? false,
        simulatedCommunityCount: json['simulatedCommunityCount'] as int? ?? 0,
        completedAtIso: json['completedAtIso'] as String?,
      );
}
