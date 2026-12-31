import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/models/animal.dart';
import 'package:rainwater_calculator/models/conservation_project.dart';
import 'package:rainwater_calculator/models/exhibit.dart';
import 'package:rainwater_calculator/models/feeding_event.dart';
import 'package:rainwater_calculator/models/park.dart';
import 'package:rainwater_calculator/models/pledge.dart';
import 'package:rainwater_calculator/models/public_path.dart';
import 'package:rainwater_calculator/models/story.dart';

void main() {
  group('ZooTrail model validation', () {
    test('Park accepts valid stable ID and round-trips JSON', () {
      final park = Park(
        id: 'zootrail-main',
        name: 'ZooTrail Wildlife Park',
        description: 'Family-friendly wildlife sanctuary.',
        openingHours: '09:00 - 18:00',
        isSimulated: true,
      );
      final restored = Park.fromJson(park.toJson());
      expect(restored.id, 'zootrail-main');
      expect(restored.isSimulated, isTrue);
    });

    test('Park rejects invalid stable ID', () {
      expect(
        () => Park(
          id: 'Invalid ID!',
          name: 'Bad Park',
          description: 'Desc',
          openingHours: '09:00 - 17:00',
          isSimulated: true,
        ),
        throwsArgumentError,
      );
    });

    test('Exhibit validates normalized map coordinates', () {
      expect(
        () => Exhibit(
          id: 'savanna-01',
          parkId: 'zootrail-main',
          name: 'Savanna Plains',
          zone: 'Savanna',
          mapX: 1.5,
          mapY: 0.4,
          summary: 'Out of bounds X.',
        ),
        throwsArgumentError,
      );
    });

    test('PublicPath rejects self-loop paths', () {
      expect(
        () => PublicPath(
          id: 'path-01',
          parkId: 'zootrail-main',
          fromExhibitId: 'savanna-01',
          toExhibitId: 'savanna-01',
          distanceMeters: 50,
          estimatedMinutes: 2,
        ),
        throwsArgumentError,
      );
    });

    test('ConservationProject requires https URL', () {
      expect(
        () => ConservationProject(
          id: 'proj-01',
          title: 'Coral Care',
          partnerName: 'Ocean Trust',
          summary: 'Reef restoration.',
          officialUrl: 'http://example.org',
        ),
        throwsArgumentError,
      );
    });

    test('Animal, FeedingEvent, AnimalStory, and ConservationPledge round-trip JSON', () {
      final animal = Animal(
        id: 'red-panda-01',
        exhibitId: 'bamboo-grove',
        commonName: 'Red Panda',
        scientificName: 'Ailurus fulgens',
        conservationStatus: 'Endangered',
        habitat: 'Temperate forests',
        funFact: 'Uses its bushy tail like a blanket.',
      );
      expect(Animal.fromJson(animal.toJson()).commonName, 'Red Panda');

      final event = FeedingEvent(
        id: 'feed-01',
        exhibitId: 'bamboo-grove',
        title: 'Morning Bamboo Snack',
        keeperName: 'Keeper Maya',
        timeLabel: '10:30 AM',
        zone: 'Rainforest',
        status: FeedingStatus.upcoming,
        notes: 'Fresh shoots and apples.',
      );
      expect(FeedingEvent.fromJson(event.toJson()).status, FeedingStatus.upcoming);

      final story = AnimalStory(
        id: 'story-01',
        animalId: 'red-panda-01',
        title: 'High in the Canopy',
        dateLabel: 'Today',
        summary: 'A peek at morning life.',
        chapters: ['Waking up above the mist.'],
        audioDurationSeconds: 120,
        transcript: 'Welcome to the Red Panda audio guide.',
      );
      expect(AnimalStory.fromJson(story.toJson()).chapters.length, 1);

      final pledge = ConservationPledge(
        id: 'pledge-01',
        title: 'Bring a reusable bottle',
        category: 'Plastic-Free',
        description: 'Skip single-use plastic bottles during your visit.',
        simulatedCommunityCount: 42,
      );
      expect(ConservationPledge.fromJson(pledge.toJson()).title, pledge.title);
    });
  });
}
