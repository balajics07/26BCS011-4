import 'model_validation.dart';

/// Represents a walkable public path connecting two exhibits or landmarks.
class PublicPath {
  PublicPath({
    required this.id,
    required this.parkId,
    required this.fromExhibitId,
    required this.toExhibitId,
    required this.distanceMeters,
    required this.estimatedMinutes,
    this.isStepFree = true,
    this.isSimulated = true,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireStableId(parkId, fieldName: 'parkId');
    ModelValidation.requireStableId(fromExhibitId, fieldName: 'fromExhibitId');
    ModelValidation.requireStableId(toExhibitId, fieldName: 'toExhibitId');
    if (fromExhibitId == toExhibitId) {
      throw ArgumentError('A public path must connect two different exhibits.');
    }
    ModelValidation.requireRange(distanceMeters, 1, 10000, 'distanceMeters');
    ModelValidation.requireRange(estimatedMinutes, 1, 120, 'estimatedMinutes');
  }

  final String id;
  final String parkId;
  final String fromExhibitId;
  final String toExhibitId;
  final int distanceMeters;
  final int estimatedMinutes;
  final bool isStepFree;
  final bool isSimulated;

  Map<String, dynamic> toJson() => {
        'id': id,
        'parkId': parkId,
        'fromExhibitId': fromExhibitId,
        'toExhibitId': toExhibitId,
        'distanceMeters': distanceMeters,
        'estimatedMinutes': estimatedMinutes,
        'isStepFree': isStepFree,
        'isSimulated': isSimulated,
      };

  factory PublicPath.fromJson(Map<String, dynamic> json) => PublicPath(
        id: json['id'] as String,
        parkId: json['parkId'] as String,
        fromExhibitId: json['fromExhibitId'] as String,
        toExhibitId: json['toExhibitId'] as String,
        distanceMeters: json['distanceMeters'] as int,
        estimatedMinutes: json['estimatedMinutes'] as int,
        isStepFree: json['isStepFree'] as bool? ?? true,
        isSimulated: json['isSimulated'] as bool? ?? true,
      );
}
