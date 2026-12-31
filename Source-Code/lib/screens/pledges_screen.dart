import 'package:flutter/material.dart';

import '../models/pledge.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

/// Conservation pledges & official project links screen.
class PledgesScreen extends StatefulWidget {
  const PledgesScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<PledgesScreen> createState() => _PledgesScreenState();
}

class _PledgesScreenState extends State<PledgesScreen> {
  late List<ConservationPledge> _pledges;

  @override
  void initState() {
    super.initState();
    _pledges = widget.repository.getDefaultPledges();
  }

  void _togglePledge(int index) {
    setState(() {
      final current = _pledges[index];
      _pledges[index] = current.copyWith(isCompleted: !current.isCompleted);
    });
  }

  @override
  Widget build(BuildContext context) {
    final projects = widget.repository.getProjects();
    final completedCount = _pledges.where((p) => p.isCompleted).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Conservation Pledges',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SimulatedBadge(label: 'Demo Counts'),
          ],
        ),
        const SizedBox(height: 6),
        Text('You have completed $completedCount of ${_pledges.length} pledges.'),
        const SizedBox(height: 12),
        for (var i = 0; i < _pledges.length; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: CheckboxListTile(
              value: _pledges[i].isCompleted,
              onChanged: (_) => _togglePledge(i),
              title: Text(_pledges[i].title),
              subtitle: Text(
                '${_pledges[i].description}\n${_pledges[i].simulatedCommunityCount} visitors (simulated)',
              ),
              isThreeLine: true,
            ),
          ),
        const SizedBox(height: 16),
        Text(
          'Conservation Projects (Official Link Placeholders)',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        for (final project in projects)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: const Icon(Icons.public_outlined),
              title: Text(project.title),
              subtitle: Text('${project.partnerName}\n${project.summary}'),
              isThreeLine: true,
              trailing: const Icon(Icons.open_in_new),
              onTap: () {
                showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(project.title),
                    content: Text(
                      'Sample external link:\n${project.officialUrl}\n\nReplace with the official verified donation URL before release.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
