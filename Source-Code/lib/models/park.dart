import 'model_validation.dart';

/// Represents a zoo park managed inside ZooTrail.
class Park {
  Park({
    required this.id,
    required this.name,
    required this.description,
    required this.openingHours,
    required this.isSimulated,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireNonEmpty(name, 'name');
    ModelValidation.requireNonEmpty(description, 'description');
    ModelValidation.requireNonEmpty(openingHours, 'openingHours');
  }

  final String id;
  final String name;
  final String description;
  final String openingHours;
  final bool isSimulated;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'openingHours': openingHours,
        'isSimulated': isSimulated,
      };

  factory Park.fromJson(Map<String, dynamic> json) => Park(
        id: json['id'] as String,
        name: json['name'] as String,
        description: json['description'] as String,
        openingHours: json['openingHours'] as String,
        isSimulated: json['isSimulated'] as bool? ?? true,
      );
}
