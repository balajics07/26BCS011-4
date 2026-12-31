import 'package:flutter/material.dart';

import '../models/feeding_event.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

/// Keeper-posted feeding alerts screen with local reminder toggles.
class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final Set<String> _remindedIds = <String>{};

  String _statusLabel(FeedingStatus status) {
    switch (status) {
      case FeedingStatus.liveSoon:
        return 'Live Soon';
      case FeedingStatus.upcoming:
        return 'Upcoming';
      case FeedingStatus.completed:
        return 'Completed';
    }
  }

  @override
  Widget build(BuildContext context) {
    final events = widget.repository.getFeedingEvents();
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Keeper Feeding Alerts',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SimulatedBadge(label: 'Simulated Feed'),
          ],
        ),
        const SizedBox(height: 6),
        const Text('Tap the bell icon to save a local reminder during your visit.'),
        const SizedBox(height: 16),
        for (final event in events)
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
                        backgroundColor: event.status == FeedingStatus.liveSoon
                            ? scheme.tertiaryContainer
                            : scheme.secondaryContainer,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text('${event.timeLabel} · ${event.zone} · ${event.keeperName}'),
                  const SizedBox(height: 6),
                  Text(event.notes),
                  const SizedBox(height: 10),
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
