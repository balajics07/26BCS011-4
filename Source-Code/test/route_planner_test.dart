import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/models/public_path.dart';
import 'package:rainwater_calculator/services/route_planner.dart';

void main() {
  final paths = [
    PublicPath(
      id: 'path-a-b',
      parkId: 'zootrail-main',
      fromExhibitId: 'a',
      toExhibitId: 'b',
      distanceMeters: 100,
      estimatedMinutes: 2,
      isStepFree: false,
      isSimulated: false,
    ),
    PublicPath(
      id: 'path-b-c',
      parkId: 'zootrail-main',
      fromExhibitId: 'b',
      toExhibitId: 'c',
      distanceMeters: 100,
      estimatedMinutes: 2,
      isStepFree: true,
      isSimulated: false,
    ),
    PublicPath(
      id: 'path-a-c-accessible',
      parkId: 'zootrail-main',
      fromExhibitId: 'a',
      toExhibitId: 'c',
      distanceMeters: 260,
      estimatedMinutes: 5,
      isStepFree: true,
      isSimulated: true,
    ),
  ];

  group('RoutePlanner', () {
    test('chooses shortest open public path', () {
      final route = RoutePlanner.planRoute(
        paths: paths,
        startExhibitId: 'a',
        endExhibitId: 'c',
      );
      expect(route, isNotNull);
      expect(route!.exhibitIds, ['a', 'b', 'c']);
      expect(route.totalDistanceMeters, 200);
      expect(route.isVerified, isTrue);
      expect(route.warningLabel, isNull);
    });

    test('respects step-free setting and flags unverified simulated route', () {
      final route = RoutePlanner.planRoute(
        paths: paths,
        startExhibitId: 'a',
        endExhibitId: 'c',
        requireStepFree: true,
      );
      expect(route, isNotNull);
      expect(route!.pathIds, ['path-a-c-accessible']);
      expect(route.isStepFree, isTrue);
      expect(route.isVerified, isFalse);
      expect(route.warningLabel, isNotNull);
    });

    test('avoids closed paths and returns null when unreachable', () {
      final route = RoutePlanner.planRoute(
        paths: paths,
        startExhibitId: 'a',
        endExhibitId: 'c',
        closedPathIds: {'path-a-b', 'path-a-c-accessible'},
      );
      expect(route, isNull);
    });
  });
}
