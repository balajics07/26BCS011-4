import '../models/animal.dart';
import '../models/conservation_project.dart';
import '../models/exhibit.dart';
import '../models/feeding_event.dart';
import '../models/park.dart';
import '../models/pledge.dart';
import '../models/public_path.dart';
import '../models/story.dart';
import '../repositories/zoo_repository.dart';

/// Clearly labeled simulated/sample ZooTrail dataset for offline-first use.
class LocalZooRepository implements ZooRepository {
  const LocalZooRepository();

  @override
  Park getPark() => Park(
        id: 'zootrail-main',
        name: 'ZooTrail Wildlife Park',
        description:
            'An accessible wildlife sanctuary designed for visitors of all ages.',
        openingHours: '09:00 AM – 06:00 PM',
        isSimulated: true,
      );

  @override
  List<Exhibit> getExhibits() => [
        Exhibit(
          id: 'savanna-plains',
          parkId: 'zootrail-main',
          name: 'Savanna Plains',
          zone: 'Savanna',
          mapX: 0.25,
          mapY: 0.30,
          summary: 'Wide grassland overlook with giraffes, zebras, and lions.',
          isAccessible: true,
          hasAudioGuide: true,
        ),
        Exhibit(
          id: 'rainforest-canopy',
          parkId: 'zootrail-main',
          name: 'Rainforest Canopy',
          zone: 'Rainforest',
          mapX: 0.68,
          mapY: 0.28,
          summary: 'Shaded boardwalk featuring red pandas and tropical birds.',
          isAccessible: true,
          hasAudioGuide: true,
        ),
        Exhibit(
          id: 'aquatic-cove',
          parkId: 'zootrail-main',
          name: 'Aquatic Cove',
          zone: 'Aquatic',
          mapX: 0.72,
          mapY: 0.68,
          summary: 'Underwater viewing tunnel with sea otters and penguins.',
          isAccessible: true,
          hasAudioGuide: true,
        ),
        Exhibit(
          id: 'pollinator-garden',
          parkId: 'zootrail-main',
          name: 'Pollinator Garden',
          zone: 'Gardens',
          mapX: 0.28,
          mapY: 0.72,
          summary: 'Quiet sensory garden supporting native bees and butterflies.',
          isAccessible: true,
          hasAudioGuide: false,
        ),
      ];

  @override
  List<PublicPath> getPublicPaths() => [
        PublicPath(
          id: 'path-savanna-rainforest',
          parkId: 'zootrail-main',
          fromExhibitId: 'savanna-plains',
          toExhibitId: 'rainforest-canopy',
          distanceMeters: 240,
          estimatedMinutes: 4,
        ),
        PublicPath(
          id: 'path-rainforest-aquatic',
          parkId: 'zootrail-main',
          fromExhibitId: 'rainforest-canopy',
          toExhibitId: 'aquatic-cove',
          distanceMeters: 190,
          estimatedMinutes: 3,
        ),
        PublicPath(
          id: 'path-aquatic-garden',
          parkId: 'zootrail-main',
          fromExhibitId: 'aquatic-cove',
          toExhibitId: 'pollinator-garden',
          distanceMeters: 210,
          estimatedMinutes: 4,
        ),
        PublicPath(
          id: 'path-garden-savanna',
          parkId: 'zootrail-main',
          fromExhibitId: 'pollinator-garden',
          toExhibitId: 'savanna-plains',
          distanceMeters: 180,
          estimatedMinutes: 3,
        ),
      ];

  @override
  List<Animal> getAnimals() => [
        Animal(
          id: 'red-panda-01',
          exhibitId: 'rainforest-canopy',
          commonName: 'Red Panda',
          scientificName: 'Ailurus fulgens',
          conservationStatus: 'Endangered',
          habitat: 'Eastern Himalayan temperate forests',
          funFact: 'Uses its bushy tail as a warm blanket in cool weather.',
        ),
        Animal(
          id: 'giraffe-01',
          exhibitId: 'savanna-plains',
          commonName: 'Reticulated Giraffe',
          scientificName: 'Giraffa reticulata',
          conservationStatus: 'Endangered',
          habitat: 'Open savannas and woodlands',
          funFact: 'Each giraffe has a completely unique coat pattern.',
        ),
        Animal(
          id: 'sea-otter-01',
          exhibitId: 'aquatic-cove',
          commonName: 'Sea Otter',
          scientificName: 'Enhydra lutris',
          conservationStatus: 'Endangered',
          habitat: 'Coastal kelp forests',
          funFact: 'Holds paws with other otters while resting on water.',
        ),
      ];

  @override
  List<FeedingEvent> getFeedingEvents() => [
        FeedingEvent(
          id: 'feed-giraffe-morning',
          exhibitId: 'savanna-plains',
          title: 'Giraffe Leaf Browse',
          keeperName: 'Keeper Arjun',
          timeLabel: '10:30 AM',
          zone: 'Savanna',
          status: FeedingStatus.liveSoon,
          notes: 'Acacia branches placed at the upper viewing deck.',
        ),
        FeedingEvent(
          id: 'feed-red-panda-snack',
          exhibitId: 'rainforest-canopy',
          title: 'Red Panda Bamboo Snack',
          keeperName: 'Keeper Maya',
          timeLabel: '12:00 PM',
          zone: 'Rainforest',
          status: FeedingStatus.upcoming,
          notes: 'Fresh bamboo shoots and sliced apples on the bridge.',
        ),
        FeedingEvent(
          id: 'feed-otter-enrichment',
          exhibitId: 'aquatic-cove',
          title: 'Sea Otter Puzzle Feed',
          keeperName: 'Keeper Leo',
          timeLabel: '09:15 AM',
          zone: 'Aquatic',
          status: FeedingStatus.completed,
          notes: 'Ice treats and shellfish inside enrichment toys.',
        ),
      ];

  @override
  List<AnimalStory> getStories() => [
        AnimalStory(
          id: 'story-red-panda-day',
          animalId: 'red-panda-01',
          title: 'Morning in the Bamboo Mist',
          dateLabel: 'Animal of the Day',
          summary:
              'Meet our shy tree-climber and discover how keepers protect forest habitats.',
          chapters: const [
            'As the morning breeze cools the canopy, the red panda stretches along its favorite moss-covered branch.',
            'Flexible ankles let it climb down tree trunks head-first to search for tender bamboo shoots.',
            'Protecting mountain bamboo forests helps keep both red pandas and local streams healthy.',
          ],
          audioDurationSeconds: 95,
          transcript:
              'Welcome to ZooTrail Audio. Today we visit the Rainforest Canopy to meet the Red Panda, a gentle climber native to Himalayan forests. Listen for rustling leaves as it explores the morning browse.',
        ),
        AnimalStory(
          id: 'story-giraffe-horizon',
          animalId: 'giraffe-01',
          title: 'Tall Watchers of the Plains',
          dateLabel: 'Featured Archive',
          summary:
              'How giraffes use height, teamwork, and long tongues to thrive in the savanna.',
          chapters: const [
            'From 18 feet high, giraffes spot distant movement across the grassland.',
            'Their dark prehensile tongues gently pluck leaves around sharp acacia thorns.',
          ],
          audioDurationSeconds: 80,
          transcript:
              'In the Savanna Plains, our reticulated giraffes start the morning browsing high canopy leaves. Notice the unique geometric patterns on each coat.',
        ),
      ];

  @override
  List<ConservationProject> getProjects() => [
        ConservationProject(
          id: 'proj-bamboo-corridors',
          title: 'Bamboo Forest Corridors',
          partnerName: 'Wildlife Habitat Trust (Sample)',
          summary:
              'Reconnecting mountain bamboo habitats for red pandas and local communities.',
          officialUrl: 'https://example.org/zootrail-bamboo-sample',
          isPlaceholderUrl: true,
        ),
        ConservationProject(
          id: 'proj-kelp-recovery',
          title: 'Coastal Kelp Recovery',
          partnerName: 'Ocean Care Coalition (Sample)',
          summary:
              'Restoring kelp forests that shelter sea otters and marine biodiversity.',
          officialUrl: 'https://example.org/zootrail-kelp-sample',
          isPlaceholderUrl: true,
        ),
      ];

  @override
  List<ConservationPledge> getDefaultPledges() => [
        ConservationPledge(
          id: 'pledge-reusable-bottle',
          title: 'Bring a reusable water bottle',
          category: 'Plastic-Free',
          description: 'Skip single-use plastic bottles during your park visit.',
          simulatedCommunityCount: 128,
        ),
        ConservationPledge(
          id: 'pledge-pollinators',
          title: 'Plant native flowers at home',
          category: 'Habitats',
          description: 'Create a small safe space for bees and butterflies.',
          simulatedCommunityCount: 94,
        ),
        ConservationPledge(
          id: 'pledge-save-energy',
          title: 'Switch off unused lights',
          category: 'Energy',
          description: 'Save electricity daily to protect wildlife climates.',
          simulatedCommunityCount: 156,
        ),
      ];
}
