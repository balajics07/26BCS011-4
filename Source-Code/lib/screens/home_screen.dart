import 'package:flutter/material.dart';

import '../models/feeding_event.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

/// Home overview screen showing the selected park, animal of the day,
/// upcoming feeding sessions, a map shortcut, and conservation highlights.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.repository,
    required this.onOpenMap,
    required this.onOpenAlerts,
    required this.onOpenStories,
    required this.onOpenPledges,
    this.lastUpdatedLabel = 'Offline sample snapshot (no live sync)',
  });

  final ZooRepository repository;
  final VoidCallback onOpenMap;
  final VoidCallback onOpenAlerts;
  final VoidCallback onOpenStories;
  final VoidCallback onOpenPledges;
  final String lastUpdatedLabel;

  @override
  Widget build(BuildContext context) {
    final park = repository.getPark();
    final featuredStory = repository.getStories().first;
    final upcomingFeeds = repository
        .getFeedingEvents()
        .where((e) => e.status != FeedingStatus.completed)
        .take(2)
        .toList();
    final projects = repository.getProjects();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.park, color: scheme.onPrimaryContainer),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        park.name,
                        style: textTheme.headlineSmall?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    const SimulatedBadge(label: 'Demo Data'),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  park.description,
                  style: TextStyle(color: scheme.onPrimaryContainer),
                ),
                const SizedBox(height: 8),
                Text(
                  'Open ${park.openingHours}',
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Last updated: $lastUpdatedLabel',
                  style: textTheme.labelMedium?.copyWith(
                    color: scheme.onPrimaryContainer.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: onOpenMap,
          icon: const Icon(Icons.map_outlined),
          label: const Text('Open Interactive Park Map'),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text('Animal of the Day', style: textTheme.titleLarge),
            ),
            TextButton(
              onPressed: onOpenStories,
              child: const Text('Read story'),
            ),
          ],
        ),
        Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onOpenStories,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          featuredStory.title,
                          style: textTheme.titleMedium,
                        ),
                      ),
                      const SimulatedBadge(label: 'Demo Story'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(featuredStory.summary),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text('Upcoming Feedings', style: textTheme.titleLarge),
            ),
            TextButton(
              onPressed: onOpenAlerts,
              child: const Text('View all'),
            ),
          ],
        ),
        for (final event in upcomingFeeds)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Icon(Icons.schedule, color: scheme.primary),
              title: Text(event.title),
              subtitle: Text('${event.timeLabel} · ${event.zone} · ${event.keeperName}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: onOpenAlerts,
            ),
          ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Text('Conservation Highlights', style: textTheme.titleLarge),
            ),
            TextButton(
              onPressed: onOpenPledges,
              child: const Text('Take a pledge'),
            ),
          ],
        ),
        for (final project in projects.take(2))
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Icon(Icons.volunteer_activism_outlined, color: scheme.secondary),
              title: Text(project.title),
              subtitle: Text(project.summary),
              trailing: const Icon(Icons.chevron_right),
              onTap: onOpenPledges,
            ),
          ),
      ],
    );
  }
}
