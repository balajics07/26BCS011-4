import 'package:flutter/material.dart';

import '../models/feeding_event.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

enum _DemoRole { visitor, keeper }

/// Authorised keeper console to add, edit, and cancel feeding events.
///
/// Uses a local demo role switcher initially; real publishing must enforce
/// server-side role checks on an authenticated backend.
class KeeperConsoleScreen extends StatefulWidget {
  const KeeperConsoleScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<KeeperConsoleScreen> createState() => _KeeperConsoleScreenState();
}

class _KeeperConsoleScreenState extends State<KeeperConsoleScreen> {
  _DemoRole _role = _DemoRole.visitor;
  late List<FeedingEvent> _events;

  @override
  void initState() {
    super.initState();
    _events = List<FeedingEvent>.from(widget.repository.getFeedingEvents());
  }

  bool get _isKeeper => _role == _DemoRole.keeper;

  Future<void> _openEventDialog({FeedingEvent? existing}) async {
    final exhibits = widget.repository.getExhibits();
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final keeperCtrl = TextEditingController(text: existing?.keeperName ?? 'Keeper Demo');
    final timeCtrl = TextEditingController(text: existing?.timeLabel ?? '');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    var selectedExhibitId = existing?.exhibitId ?? exhibits.first.id;
    var selectedStatus = existing?.status ?? FeedingStatus.scheduled;

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add Feeding Event' : 'Edit Feeding Event'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Event title'),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  initialValue: selectedExhibitId,
                  decoration: const InputDecoration(labelText: 'Exhibit'),
                  items: exhibits
                      .map((e) => DropdownMenuItem(value: e.id, child: Text(e.name)))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => selectedExhibitId = value);
                    }
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: keeperCtrl,
                  decoration: const InputDecoration(labelText: 'Keeper name'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: timeCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Start time (leave blank if unconfirmed)',
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<FeedingStatus>(
                  initialValue: selectedStatus,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: const [
                    DropdownMenuItem(value: FeedingStatus.scheduled, child: Text('Scheduled')),
                    DropdownMenuItem(value: FeedingStatus.delayed, child: Text('Delayed')),
                    DropdownMenuItem(value: FeedingStatus.cancelled, child: Text('Cancelled')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setDialogState(() => selectedStatus = value);
                    }
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: notesCtrl,
                  decoration: const InputDecoration(labelText: 'Notes'),
                  maxLines: 2,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (titleCtrl.text.trim().isEmpty ||
                    keeperCtrl.text.trim().isEmpty ||
                    notesCtrl.text.trim().isEmpty) {
                  return;
                }
                Navigator.of(context).pop(true);
              },
              child: const Text('Save Locally'),
            ),
          ],
        ),
      ),
    );

    if (saved == true && mounted) {
      final exhibit = exhibits.firstWhere((e) => e.id == selectedExhibitId);
      final event = FeedingEvent(
        id: existing?.id ?? 'demo-feed-${DateTime.now().millisecondsSinceEpoch}',
        exhibitId: exhibit.id,
        title: titleCtrl.text.trim(),
        keeperName: keeperCtrl.text.trim(),
        timeLabel: timeCtrl.text.trim(),
        zone: exhibit.zone,
        status: selectedStatus,
        notes: notesCtrl.text.trim(),
        source: 'Local demo keeper draft (not published to server)',
        lastUpdatedLabel: 'Updated locally in demo mode',
        isSimulated: true,
      );

      setState(() {
        if (existing == null) {
          _events.insert(0, event);
        } else {
          final index = _events.indexWhere((e) => e.id == existing.id);
          if (index != -1) _events[index] = event;
        }
      });
    }

    titleCtrl.dispose();
    keeperCtrl.dispose();
    timeCtrl.dispose();
    notesCtrl.dispose();
  }

  void _cancelEvent(FeedingEvent event) {
    setState(() {
      final index = _events.indexWhere((e) => e.id == event.id);
      if (index == -1) return;
      _events[index] = FeedingEvent(
        id: event.id,
        exhibitId: event.exhibitId,
        title: event.title,
        keeperName: event.keeperName,
        timeLabel: event.timeLabel,
        zone: event.zone,
        status: FeedingStatus.cancelled,
        notes: event.notes,
        source: 'Local demo keeper cancellation',
        lastUpdatedLabel: 'Cancelled locally in demo mode',
        isSimulated: true,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Keeper Console (Demo)'),
      ),
      floatingActionButton: _isKeeper
          ? FloatingActionButton.extended(
              onPressed: () => _openEventDialog(),
              icon: const Icon(Icons.add),
              label: const Text('Add Event'),
            )
          : null,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: scheme.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.admin_panel_settings_outlined,
                          color: scheme.onTertiaryContainer),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Local Demo Role Switch',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: scheme.onTertiaryContainer,
                              ),
                        ),
                      ),
                      const SimulatedBadge(label: 'Demo Only'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Changes stay on this device. Real publishing requires server-side role checks.',
                    style: TextStyle(color: scheme.onTertiaryContainer),
                  ),
                  const SizedBox(height: 10),
                  SegmentedButton<_DemoRole>(
                    segments: const [
                      ButtonSegment(value: _DemoRole.visitor, label: Text('Visitor (Read-only)')),
                      ButtonSegment(value: _DemoRole.keeper, label: Text('Demo Keeper')),
                    ],
                    selected: {_role},
                    onSelectionChanged: (selection) {
                      setState(() => _role = selection.first);
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (final event in _events)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(event.title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      '${event.timeLabel.isEmpty ? 'Time not posted' : event.timeLabel} · ${event.zone} · ${event.status.name}',
                    ),
                    const SizedBox(height: 4),
                    Text(event.source, style: Theme.of(context).textTheme.labelMedium),
                    if (_isKeeper) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton.icon(
                            onPressed: () => _openEventDialog(existing: event),
                            icon: const Icon(Icons.edit_outlined),
                            label: const Text('Edit'),
                          ),
                          if (event.status != FeedingStatus.cancelled)
                            TextButton.icon(
                              onPressed: () => _cancelEvent(event),
                              icon: const Icon(Icons.cancel_outlined),
                              label: const Text('Cancel'),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
