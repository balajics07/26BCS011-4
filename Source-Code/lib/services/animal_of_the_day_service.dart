import '../models/animal.dart';
import '../models/exhibit.dart';
import '../models/story.dart';

/// Resolved Animal-of-the-Day selection with safe null handling for missing content.
class AnimalOfTheDaySelection {
  const AnimalOfTheDaySelection({
    required this.dateKey,
    required this.animal,
    required this.story,
    required this.exhibit,
    required this.isOfflineFallback,
    required this.fallbackMessage,
  });

  final String dateKey;
  final Animal? animal;
  final AnimalStory? story;
  final Exhibit? exhibit;
  final bool isOfflineFallback;
  final String? fallbackMessage;

  bool get hasAnimal => animal != null;
  String get funFact => animal?.funFact ?? 'Fun fact unavailable while offline.';
}

/// Deterministically selects one animal per park local calendar date.
class AnimalOfTheDayService {
  const AnimalOfTheDayService._();

  static AnimalOfTheDaySelection selectForDate({
    required DateTime parkLocalDate,
    required List<Animal> animals,
    required List<AnimalStory> stories,
    required List<Exhibit> exhibits,
  }) {
    final dateKey =
        '${parkLocalDate.year.toString().padLeft(4, '0')}-'
        '${parkLocalDate.month.toString().padLeft(2, '0')}-'
        '${parkLocalDate.day.toString().padLeft(2, '0')}';

    if (animals.isEmpty) {
      return AnimalOfTheDaySelection(
        dateKey: dateKey,
        animal: null,
        story: null,
        exhibit: null,
        isOfflineFallback: true,
        fallbackMessage:
            'No animals are available in the offline catalogue right now.',
      );
    }

    // Prefer verified animals; gracefully fall back to simulated/offline entries.
    final verifiedAnimals = animals.where((a) => !a.isSimulated).toList();
    final catalogue = verifiedAnimals.isNotEmpty ? verifiedAnimals : animals;
    final usingOfflineFallback = verifiedAnimals.isEmpty;

    final dayNumber = DateTime.utc(
      parkLocalDate.year,
      parkLocalDate.month,
      parkLocalDate.day,
    ).difference(DateTime.utc(2026, 1, 1)).inDays;

    final index = dayNumber.abs() % catalogue.length;
    final selectedAnimal = catalogue[index];

    AnimalStory? matchedStory;
    for (final story in stories) {
      if (story.animalId == selectedAnimal.id) {
        matchedStory = story;
        break;
      }
    }

    Exhibit? matchedExhibit;
    for (final exhibit in exhibits) {
      if (exhibit.id == selectedAnimal.exhibitId) {
        matchedExhibit = exhibit;
        break;
      }
    }

    String? message;
    if (matchedStory == null) {
      message = 'Story content is not available offline yet for ${selectedAnimal.commonName}.';
    } else if (usingOfflineFallback) {
      message = 'Showing offline sample catalogue (no verified live feed connected).';
    }

    return AnimalOfTheDaySelection(
      dateKey: dateKey,
      animal: selectedAnimal,
      story: matchedStory,
      exhibit: matchedExhibit,
      isOfflineFallback: usingOfflineFallback,
      fallbackMessage: message,
    );
  }
}
