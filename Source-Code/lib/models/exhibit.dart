import 'model_validation.dart';

/// Represents a habitat or visitor exhibit on the interactive park map.
class Exhibit {
  Exhibit({
    required this.id,
    required this.parkId,
    required this.name,
    required this.zone,
    required this.mapX,
    required this.mapY,
    required this.summary,
    this.isAccessible = true,
    this.hasAudioGuide = false,
    this.isSimulated = true,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireStableId(parkId, fieldName: 'parkId');
    ModelValidation.requireNonEmpty(name, 'name');
    ModelValidation.requireNonEmpty(zone, 'zone');
    ModelValidation.requireNonEmpty(summary, 'summary');
    ModelValidation.requireRange(mapX, 0.0, 1.0, 'mapX');
    ModelValidation.requireRange(mapY, 0.0, 1.0, 'mapY');
  }

  final String id;
  final String parkId;
  final String name;
  final String zone;

  /// Normalized map coordinates (0.0 to 1.0) for offline vector rendering.
  final double mapX;
  final double mapY;

  final String summary;
  final bool isAccessible;
  final bool hasAudioGuide;
  final bool isSimulated;

  Map<String, dynamic> toJson() => {
        'id': id,
        'parkId': parkId,
        'name': name,
        'zone': zone,
        'mapX': mapX,
        'mapY': mapY,
        'summary': summary,
        'isAccessible': isAccessible,
        'hasAudioGuide': hasAudioGuide,
        'isSimulated': isSimulated,
      };

  factory Exhibit.fromJson(Map<String, dynamic> json) => Exhibit(
        id: json['id'] as String,
        parkId: json['parkId'] as String,
        name: json['name'] as String,
        zone: json['zone'] as String,
        mapX: (json['mapX'] as num).toDouble(),
        mapY: (json['mapY'] as num).toDouble(),
        summary: json['summary'] as String,
        isAccessible: json['isAccessible'] as bool? ?? true,
        hasAudioGuide: json['hasAudioGuide'] as bool? ?? false,
        isSimulated: json['isSimulated'] as bool? ?? true,
      );
}
