import '../models/animal.dart';
import '../models/conservation_project.dart';
import '../models/exhibit.dart';
import '../models/feeding_event.dart';
import '../models/park.dart';
import '../models/pledge.dart';
import '../models/public_path.dart';
import '../models/story.dart';
import '../repositories/zoo_repository.dart';

/// Fictional park dataset ("Whispering Pines Sanctuary") for offline testing.
///
/// All records are clearly marked `isSimulated: true`.
class FictionalParkDataset implements ZooRepository {
  const FictionalParkDataset();

  @override
  Park getPark() => Park(
        id: 'whispering-pines-test',
        name: 'Whispering Pines Sanctuary (Fictional)',
        description:
            'Fictional offline test sanctuary with step-free loops for all ages.',
        openingHours: '09:00 AM – 05:30 PM',
        isSimulated: true,
      );

  @override
  List<Exhibit> getExhibits() => [
        Exhibit(
          id: 'pine-meadow',
          parkId: 'whispering-pines-test',
          name: 'Pine Meadow',
          zone: 'Woodland',
          mapX: 0.22,
          mapY: 0.34,
          summary: 'Fictional meadow habitat for spotted deer and owls.',
          isAccessible: true,
          hasAudioGuide: true,
          isSimulated: true,
        ),
        Exhibit(
          id: 'lantern-pond',
          parkId: 'whispering-pines-test',
          name: 'Lantern Pond',
          zone: 'Wetlands',
          mapX: 0.72,
          mapY: 0.42,
          summary: 'Fictional boardwalk overlooking river otters and herons.',
          isAccessible: true,
          hasAudioGuide: true,
          isSimulated: true,
        ),
        Exhibit(
          id: 'sunlit-aviary',
          parkId: 'whispering-pines-test',
          name: 'Sunlit Aviary',
          zone: 'Canopy',
          mapX: 0.50,
          mapY: 0.70,
          summary: 'Fictional walk-through aviary with songbirds and benches.',
          isAccessible: true,
          hasAudioGuide: false,
          isSimulated: true,
        ),
      ];

  @override
  List<PublicPath> getPublicPaths() => [
        PublicPath(
          id: 'test-path-meadow-pond',
          parkId: 'whispering-pines-test',
          fromExhibitId: 'pine-meadow',
          toExhibitId: 'lantern-pond',
          distanceMeters: 210,
          estimatedMinutes: 4,
          isStepFree: true,
          isSimulated: true,
        ),
        PublicPath(
          id: 'test-path-pond-aviary',
          parkId: 'whispering-pines-test',
          fromExhibitId: 'lantern-pond',
          toExhibitId: 'sunlit-aviary',
          distanceMeters: 165,
          estimatedMinutes: 3,
          isStepFree: true,
          isSimulated: true,
        ),
      ];

  @override
  List<Animal> getAnimals() => [
        Animal(
          id: 'river-otter-test',
          exhibitId: 'lantern-pond',
          commonName: 'River Otter',
          scientificName: 'Lontra canadensis',
          conservationStatus: 'Least Concern',
          habitat: 'Freshwater rivers and wetlands',
          funFact: 'Can close its ears and nostrils while diving underwater.',
          isSimulated: true,
        ),
        Animal(
          id: 'barn-owl-test',
          exhibitId: 'pine-meadow',
          commonName: 'Barn Owl',
          scientificName: 'Tyto alba',
          conservationStatus: 'Least Concern',
          habitat: 'Open meadows and woodland edges',
          funFact: 'Special wing feathers let it glide almost silently.',
          isSimulated: true,
        ),
      ];

  @override
  List<FeedingEvent> getFeedingEvents() => [
        FeedingEvent(
          id: 'test-feed-otter',
          exhibitId: 'lantern-pond',
          title: 'Otter Splash Enrichment',
          keeperName: 'Keeper Sam (Sample)',
          timeLabel: '11:15 AM',
          zone: 'Wetlands',
          status: FeedingStatus.upcoming,
          notes: 'Fictional demo feeding event for offline testing.',
          isSimulated: true,
        ),
        FeedingEvent(
          id: 'test-feed-owl',
          exhibitId: 'pine-meadow',
          title: 'Owl Keeper Talk',
          keeperName: 'Keeper Priya (Sample)',
          timeLabel: '02:00 PM',
          zone: 'Woodland',
          status: FeedingStatus.upcoming,
          notes: 'Quiet talk on nocturnal wildlife habitats (simulated).',
          isSimulated: true,
        ),
      ];

  @override
  List<AnimalStory> getStories() => [
        AnimalStory(
          id: 'test-story-otter',
          animalId: 'river-otter-test',
          title: 'Ripples at Lantern Pond',
          dateLabel: 'Offline Test Story',
          summary: 'A short fictional story about morning play in the wetlands.',
          chapters: const [
            'Before visitors arrive, the river otters slide smoothly across the wet stones.',
            'Clean streams and shady reeds keep their wetland home thriving.',
          ],
          audioDurationSeconds: 70,
          transcript:
              'Simulated offline test transcript for the River Otter at Lantern Pond.',
          isSimulated: true,
        ),
      ];

  @override
  List<ConservationProject> getProjects() => [
        ConservationProject(
          id: 'test-proj-wetlands',
          title: 'Local Wetland Cleanup (Sample)',
          partnerName: 'Fictional Conservation Group',
          summary: 'Placeholder project record for offline testing.',
          officialUrl: 'https://example.org/whispering-pines-sample',
          isPlaceholderUrl: true,
          isSimulated: true,
        ),
      ];

  @override
  List<ConservationPledge> getDefaultPledges() => [
        ConservationPledge(
          id: 'test-pledge-litter',
          title: 'Pack out all litter',
          category: 'Clean Parks',
          description: 'Leave trails cleaner than you found them (offline test).',
          simulatedCommunityCount: 55,
        ),
      ];
}
