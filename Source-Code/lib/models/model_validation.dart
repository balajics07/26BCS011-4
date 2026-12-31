/// Shared validation helpers for ZooTrail domain models.
class ModelValidation {
  const ModelValidation._();

  static final RegExp _stableIdPattern = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');

  /// Validates that [value] is a non-empty, URL-safe, lowercase kebab-case ID.
  static void requireStableId(String value, {String fieldName = 'id'}) {
    if (value.trim().isEmpty) {
      throw ArgumentError.value(value, fieldName, 'ID must not be empty.');
    }
    if (!_stableIdPattern.hasMatch(value)) {
      throw ArgumentError.value(
        value,
        fieldName,
        'ID must use lowercase letters, numbers, and hyphens only (e.g. "savanna-01").',
      );
    }
  }

  /// Validates that a required text field is not blank.
  static void requireNonEmpty(String value, String fieldName) {
    if (value.trim().isEmpty) {
      throw ArgumentError.value(value, fieldName, '$fieldName must not be empty.');
    }
  }

  /// Validates that [value] falls within [[min], [max]] inclusive.
  static void requireRange(
    num value,
    num min,
    num max,
    String fieldName,
  ) {
    if (value < min || value > max) {
      throw ArgumentError.value(
        value,
        fieldName,
        '$fieldName must be between $min and $max.',
      );
    }
  }
}
