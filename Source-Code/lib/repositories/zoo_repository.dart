import '../models/animal.dart';
import '../models/conservation_project.dart';
import '../models/exhibit.dart';
import '../models/feeding_event.dart';
import '../models/park.dart';
import '../models/pledge.dart';
import '../models/public_path.dart';
import '../models/story.dart';

/// Repository contract separating UI screens from offline/live data sources.
abstract class ZooRepository {
  Park getPark();
  List<Exhibit> getExhibits();
  List<PublicPath> getPublicPaths();
  List<Animal> getAnimals();
  List<FeedingEvent> getFeedingEvents();
  List<AnimalStory> getStories();
  List<ConservationProject> getProjects();
  List<ConservationPledge> getDefaultPledges();
}
