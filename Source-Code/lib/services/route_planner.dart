import '../models/public_path.dart';

/// Result returned by [RoutePlanner.planRoute].
class PlannedRoute {
  const PlannedRoute({
    required this.exhibitIds,
    required this.pathIds,
    required this.totalDistanceMeters,
    required this.totalMinutes,
    required this.isStepFree,
    required this.isVerified,
    required this.warningLabel,
  });

  final List<String> exhibitIds;
  final List<String> pathIds;
  final int totalDistanceMeters;
  final int totalMinutes;
  final bool isStepFree;

  /// False when any segment is simulated/unverified.
  final bool isVerified;

  /// Clear UI warning shown whenever a route is unverified or simulated.
  final String? warningLabel;
}

/// Plans visitor routes exclusively along verified public paths.
///
/// Animal enclosures and staff-only areas are never added to the graph.
class RoutePlanner {
  const RoutePlanner._();

  static PlannedRoute? planRoute({
    required List<PublicPath> paths,
    required String startExhibitId,
    required String endExhibitId,
    bool requireStepFree = false,
    Set<String> closedPathIds = const <String>{},
  }) {
    if (startExhibitId == endExhibitId) {
      return PlannedRoute(
        exhibitIds: [startExhibitId],
        pathIds: const [],
        totalDistanceMeters: 0,
        totalMinutes: 0,
        isStepFree: true,
        isVerified: true,
        warningLabel: null,
      );
    }

    // Build adjacency list using only open (and optionally step-free) public paths.
    final adjacency = <String, List<_Edge>>{};
    for (final path in paths) {
      if (closedPathIds.contains(path.id)) continue;
      if (requireStepFree && !path.isStepFree) continue;

      adjacency
          .putIfAbsent(path.fromExhibitId, () => [])
          .add(_Edge(target: path.toExhibitId, path: path));
      adjacency
          .putIfAbsent(path.toExhibitId, () => [])
          .add(_Edge(target: path.fromExhibitId, path: path));
    }

    // Simple Dijkstra shortest path by distance in meters.
    final distances = <String, int>{startExhibitId: 0};
    final previousNode = <String, String>{};
    final previousPath = <String, PublicPath>{};
    final unvisited = <String>{startExhibitId, ...adjacency.keys};

    while (unvisited.isNotEmpty) {
      String? current;
      int? bestDistance;
      for (final node in unvisited) {
        final dist = distances[node];
        if (dist != null && (bestDistance == null || dist < bestDistance)) {
          bestDistance = dist;
          current = node;
        }
      }
      if (current == null || current == endExhibitId) break;
      unvisited.remove(current);

      for (final edge in adjacency[current] ?? const <_Edge>[]) {
        if (!unvisited.contains(edge.target)) continue;
        final candidate = bestDistance! + edge.path.distanceMeters;
        final existing = distances[edge.target];
        if (existing == null || candidate < existing) {
          distances[edge.target] = candidate;
          previousNode[edge.target] = current;
          previousPath[edge.target] = edge.path;
        }
      }
    }

    if (!distances.containsKey(endExhibitId)) {
      return null;
    }

    final exhibitIds = <String>[];
    final usedPaths = <PublicPath>[];
    var cursor = endExhibitId;
    exhibitIds.add(cursor);
    while (cursor != startExhibitId) {
      final path = previousPath[cursor]!;
      usedPaths.add(path);
      cursor = previousNode[cursor]!;
      exhibitIds.add(cursor);
    }

    final orderedExhibits = exhibitIds.reversed.toList();
    final orderedPaths = usedPaths.reversed.toList();
    final allVerified = orderedPaths.every((p) => !p.isSimulated);
    final allStepFree = orderedPaths.every((p) => p.isStepFree);
    final totalDistance =
        orderedPaths.fold<int>(0, (sum, p) => sum + p.distanceMeters);
    final totalMinutes =
        orderedPaths.fold<int>(0, (sum, p) => sum + p.estimatedMinutes);

    return PlannedRoute(
      exhibitIds: orderedExhibits,
      pathIds: orderedPaths.map((p) => p.id).toList(),
      totalDistanceMeters: totalDistance,
      totalMinutes: totalMinutes,
      isStepFree: allStepFree,
      isVerified: allVerified,
      warningLabel: allVerified
          ? null
          : 'Unverified / simulated route — follow on-site park signage.',
    );
  }
}

class _Edge {
  const _Edge({required this.target, required this.path});

  final String target;
  final PublicPath path;
}
