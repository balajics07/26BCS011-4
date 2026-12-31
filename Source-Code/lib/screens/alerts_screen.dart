import 'package:flutter/material.dart';

import '../models/feeding_event.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';
import 'keeper_console_screen.dart';

/// Displays keeper-posted feeding events with exhibit, start time, status
/// (scheduled, delayed, cancelled), source, and last-updated timestamp.
class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final Set<String> _remindedIds = <String>{};
  String _selectedFilter = 'All';

  String _statusLabel(FeedingStatus status) {
    switch (status) {
      case FeedingStatus.scheduled:
        return 'Scheduled';
      case FeedingStatus.delayed:
        return 'Delayed';
      case FeedingStatus.cancelled:
        return 'Cancelled';
      case FeedingStatus.liveSoon:
        return 'Live Soon';
      case FeedingStatus.upcoming:
        return 'Scheduled';
      case FeedingStatus.completed:
        return 'Completed';
    }
  }

  Color _statusColor(ColorScheme scheme, FeedingStatus status) {
    switch (status) {
      case FeedingStatus.cancelled:
        return scheme.errorContainer;
      case FeedingStatus.delayed:
      case FeedingStatus.liveSoon:
        return scheme.tertiaryContainer;
      case FeedingStatus.scheduled:
      case FeedingStatus.upcoming:
      case FeedingStatus.completed:
        return scheme.secondaryContainer;
    }
  }

  @override
  Widget build(BuildContext context) {
    final events = widget.repository.getFeedingEvents();
    final exhibitNames = {
      for (final exhibit in widget.repository.getExhibits())
        exhibit.id: exhibit.name,
    };
    const filters = ['All', 'Scheduled', 'Delayed', 'Cancelled'];
    final filtered = _selectedFilter == 'All'
        ? events
        : events
            .where((e) => _statusLabel(e.status) == _selectedFilter)
            .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Keeper Feeding Times',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SimulatedBadge(label: 'Simulated Feed'),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Only keeper-posted times are shown here. If a time is blank, it has not been posted yet.',
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => KeeperConsoleScreen(repository: widget.repository),
                ),
              );
            },
            icon: const Icon(Icons.admin_panel_settings_outlined),
            label: const Text('Open Keeper Console (Demo)'),
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: filters.map((filter) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(filter),
                  selected: _selectedFilter == filter,
                  onSelected: (_) => setState(() => _selectedFilter = filter),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('No keeper-posted feeding events match this status.'),
            ),
          ),
        for (final event in filtered)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          event.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Chip(
                        label: Text(_statusLabel(event.status)),
                        backgroundColor: _statusColor(
                          Theme.of(context).colorScheme,
                          event.status,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Exhibit: ${exhibitNames[event.exhibitId] ?? event.exhibitId} (${event.zone})',
                  ),
                  Text(
                    'Start time: ${event.timeLabel.trim().isEmpty ? 'Not posted by keeper yet' : event.timeLabel}',
                  ),
                  Text('Source: ${event.source} · ${event.keeperName}'),
                  Text(
                    'Last updated: ${event.lastUpdatedLabel}',
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(event.notes),
                  const SizedBox(height: 10),
                  if (event.status != FeedingStatus.cancelled)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Semantics(
                        button: true,
                        toggled: _remindedIds.contains(event.id),
                        label: 'Remind me for ${event.title}',
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              if (!_remindedIds.add(event.id)) {
                                _remindedIds.remove(event.id);
                              }
                            });
                          },
                          icon: Icon(
                            _remindedIds.contains(event.id)
                                ? Icons.notifications_active
                                : Icons.notifications_none,
                          ),
                          label: Text(
                            _remindedIds.contains(event.id)
                                ? 'Reminder saved'
                                : 'Remind me',
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
