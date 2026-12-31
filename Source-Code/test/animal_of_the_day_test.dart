import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/sample_data.dart';
import 'package:rainwater_calculator/services/animal_of_the_day_service.dart';

void main() {
  const repo = LocalZooRepository();

  group('AnimalOfTheDayService', () {
    test('returns deterministic selection for the same park local date', () {
      final date = DateTime(2026, 12, 31, 9, 30);
      final first = AnimalOfTheDayService.selectForDate(
        parkLocalDate: date,
        animals: repo.getAnimals(),
        stories: repo.getStories(),
        exhibits: repo.getExhibits(),
      );
      final second = AnimalOfTheDayService.selectForDate(
        parkLocalDate: DateTime(2026, 12, 31, 17, 45),
        animals: repo.getAnimals(),
        stories: repo.getStories(),
        exhibits: repo.getExhibits(),
      );

      expect(first.dateKey, '2026-12-31');
      expect(first.animal?.id, second.animal?.id);
      expect(first.exhibit, isNotNull);
      expect(first.isOfflineFallback, isTrue);
    });

    test('handles empty catalogue gracefully', () {
      final empty = AnimalOfTheDayService.selectForDate(
        parkLocalDate: DateTime(2026, 12, 31),
        animals: const [],
        stories: const [],
        exhibits: const [],
      );

      expect(empty.hasAnimal, isFalse);
      expect(empty.fallbackMessage, isNotNull);
      expect(empty.funFact, contains('unavailable'));
    });

    test('handles missing story and exhibit content cleanly', () {
      final selection = AnimalOfTheDayService.selectForDate(
        parkLocalDate: DateTime(2026, 12, 31),
        animals: repo.getAnimals(),
        stories: const [],
        exhibits: const [],
      );

      expect(selection.hasAnimal, isTrue);
      expect(selection.story, isNull);
      expect(selection.exhibit, isNull);
      expect(selection.fallbackMessage, contains('not available offline'));
    });
  });
}
