import 'model_validation.dart';

/// Represents an animal featured inside an exhibit.
class Animal {
  Animal({
    required this.id,
    required this.exhibitId,
    required this.commonName,
    required this.scientificName,
    required this.conservationStatus,
    required this.habitat,
    required this.funFact,
    this.isSimulated = true,
  }) {
    ModelValidation.requireStableId(id, fieldName: 'id');
    ModelValidation.requireStableId(exhibitId, fieldName: 'exhibitId');
    ModelValidation.requireNonEmpty(commonName, 'commonName');
    ModelValidation.requireNonEmpty(scientificName, 'scientificName');
    ModelValidation.requireNonEmpty(conservationStatus, 'conservationStatus');
    ModelValidation.requireNonEmpty(habitat, 'habitat');
    ModelValidation.requireNonEmpty(funFact, 'funFact');
  }

  final String id;
  final String exhibitId;
  final String commonName;
  final String scientificName;
  final String conservationStatus;
  final String habitat;
  final String funFact;
  final bool isSimulated;

  Map<String, dynamic> toJson() => {
        'id': id,
        'exhibitId': exhibitId,
        'commonName': commonName,
        'scientificName': scientificName,
        'conservationStatus': conservationStatus,
        'habitat': habitat,
        'funFact': funFact,
        'isSimulated': isSimulated,
      };

  factory Animal.fromJson(Map<String, dynamic> json) => Animal(
        id: json['id'] as String,
        exhibitId: json['exhibitId'] as String,
        commonName: json['commonName'] as String,
        scientificName: json['scientificName'] as String,
        conservationStatus: json['conservationStatus'] as String,
        habitat: json['habitat'] as String,
        funFact: json['funFact'] as String,
        isSimulated: json['isSimulated'] as bool? ?? true,
      );
}
