import 'package:flutter/material.dart';

import '../models/exhibit.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

/// Accessible interactive park map screen with zone filters and exhibit sheets.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  String _selectedZone = 'All';

  void _showExhibitSheet(Exhibit exhibit) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exhibit.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SimulatedBadge(label: 'Sample Exhibit'),
                ],
              ),
              const SizedBox(height: 8),
              Text(exhibit.summary),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.park_outlined, size: 18),
                    label: Text(exhibit.zone),
                  ),
                  if (exhibit.isAccessible)
                    const Chip(
                      avatar: Icon(Icons.accessible, size: 18),
                      label: Text('Step-free access'),
                    ),
                  if (exhibit.hasAudioGuide)
                    const Chip(
                      avatar: Icon(Icons.headphones_outlined, size: 18),
                      label: Text('Audio guide available'),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final park = widget.repository.getPark();
    final exhibits = widget.repository.getExhibits();
    final zones = ['All', ...exhibits.map((e) => e.zone).toSet()];
    final filtered = _selectedZone == 'All'
        ? exhibits
        : exhibits.where((e) => e.zone == _selectedZone).toList();
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                park.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SimulatedBadge(label: 'Simulated Map'),
          ],
        ),
        const SizedBox(height: 4),
        Text('Open ${park.openingHours} · Pinch or drag to explore.'),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: zones.map((zone) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(zone),
                  selected: _selectedZone == zone,
                  onSelected: (_) => setState(() => _selectedZone = zone),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 260,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: ColoredBox(
              color: scheme.surfaceContainerHighest,
              child: InteractiveViewer(
                minScale: 0.8,
                maxScale: 2.5,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return Stack(
                      children: [
                        Positioned.fill(
                          child: Semantics(
                            label: 'Offline park map with ${filtered.length} exhibits shown',
                            child: CustomPaint(
                              painter: _ParkBackgroundPainter(scheme.primaryContainer),
                            ),
                          ),
                        ),
                        for (final exhibit in filtered)
                          Positioned(
                            left: (exhibit.mapX * constraints.maxWidth) - 24,
                            top: (exhibit.mapY * constraints.maxHeight) - 24,
                            child: Semantics(
                              button: true,
                              label: '${exhibit.name} in ${exhibit.zone}. Double tap for details.',
                              child: IconButton.filled(
                                onPressed: () => _showExhibitSheet(exhibit),
                                tooltip: exhibit.name,
                                icon: const Icon(Icons.location_on),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Exhibits (${filtered.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        for (final exhibit in filtered)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              minVerticalPadding: 12,
              leading: Icon(Icons.pets, color: scheme.primary),
              title: Text(exhibit.name),
              subtitle: Text('${exhibit.zone} · ${exhibit.summary}'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showExhibitSheet(exhibit),
            ),
          ),
      ],
    );
  }
}

class _ParkBackgroundPainter extends CustomPainter {
  _ParkBackgroundPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.55)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.25, size.height * 0.30)
      ..lineTo(size.width * 0.68, size.height * 0.28)
      ..lineTo(size.width * 0.72, size.height * 0.68)
      ..lineTo(size.width * 0.28, size.height * 0.72)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _ParkBackgroundPainter oldDelegate) =>
      oldDelegate.color != color;
}
