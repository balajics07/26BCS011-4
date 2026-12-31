import 'package:flutter/material.dart';

import '../models/exhibit.dart';
import '../models/public_path.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

class _FacilityMarker {
  const _FacilityMarker({
    required this.label,
    required this.detail,
    required this.icon,
    required this.mapX,
    required this.mapY,
    required this.isAccessible,
  });

  final String label;
  final String detail;
  final IconData icon;
  final double mapX;
  final double mapY;
  final bool isAccessible;
}

/// Accessible zoomable park map with exhibits, public paths, entrances,
/// toilets, rest areas, accessible facilities, and a searchable list view.
class MapScreen extends StatefulWidget {
  const MapScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedZone = 'All';
  String _query = '';
  bool _showListOnly = false;

  static const List<_FacilityMarker> _facilities = [
    _FacilityMarker(
      label: 'Main Entrance',
      detail: 'Ticketing, wheelchairs & stroller rentals (Step-free).',
      icon: Icons.door_front_door_outlined,
      mapX: 0.50,
      mapY: 0.88,
      isAccessible: true,
    ),
    _FacilityMarker(
      label: 'North Toilets',
      detail: 'Accessible restroom with baby changing station.',
      icon: Icons.wc,
      mapX: 0.48,
      mapY: 0.20,
      isAccessible: true,
    ),
    _FacilityMarker(
      label: 'Shaded Rest Area',
      detail: 'Benches, drinking water fountain & quiet seating.',
      icon: Icons.chair_outlined,
      mapX: 0.49,
      mapY: 0.50,
      isAccessible: true,
    ),
    _FacilityMarker(
      label: 'Accessible Lift',
      detail: 'Step-free ramp and lift linking upper & lower trails.',
      icon: Icons.accessible,
      mapX: 0.16,
      mapY: 0.52,
      isAccessible: true,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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

  void _showFacilitySheet(_FacilityMarker facility) {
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
                  Icon(facility.icon),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      facility.label,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SimulatedBadge(label: 'Sample Location'),
                ],
              ),
              const SizedBox(height: 8),
              Text(facility.detail),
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
    final paths = widget.repository.getPublicPaths();
    final zones = ['All', ...exhibits.map((e) => e.zone).toSet()];

    final normalizedQuery = _query.trim().toLowerCase();
    final filteredExhibits = exhibits.where((e) {
      final matchesZone = _selectedZone == 'All' || e.zone == _selectedZone;
      final matchesQuery = normalizedQuery.isEmpty ||
          e.name.toLowerCase().contains(normalizedQuery) ||
          e.zone.toLowerCase().contains(normalizedQuery) ||
          e.summary.toLowerCase().contains(normalizedQuery);
      return matchesZone && matchesQuery;
    }).toList();

    final filteredFacilities = _facilities.where((f) {
      if (normalizedQuery.isEmpty) return true;
      return f.label.toLowerCase().contains(normalizedQuery) ||
          f.detail.toLowerCase().contains(normalizedQuery);
    }).toList();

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
        Text('Open ${park.openingHours} · Pinch to zoom or use the list view.'),
        const SizedBox(height: 12),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search),
            hintText: 'Search exhibits, toilets, entrance, rest areas...',
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: SingleChildScrollView(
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
            ),
            const SizedBox(width: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, icon: Icon(Icons.map_outlined), label: Text('Map')),
                ButtonSegment(value: true, icon: Icon(Icons.list), label: Text('List')),
              ],
              selected: {_showListOnly},
              onSelectionChanged: (selection) {
                setState(() => _showListOnly = selection.first);
              },
            ),
          ],
        ),
        if (!_showListOnly) ...[
          const SizedBox(height: 12),
          SizedBox(
            height: 300,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ColoredBox(
                color: scheme.surfaceContainerHighest,
                child: InteractiveViewer(
                  minScale: 0.8,
                  maxScale: 3.0,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          Positioned.fill(
                            child: Semantics(
                              label:
                                  'Zoomable park map showing ${filteredExhibits.length} exhibits and ${filteredFacilities.length} facilities connected by public paths.',
                              child: CustomPaint(
                                painter: _PublicPathsPainter(
                                  exhibits: exhibits,
                                  paths: paths,
                                  lineColor: scheme.primary.withValues(alpha: 0.45),
                                ),
                              ),
                            ),
                          ),
                          for (final facility in filteredFacilities)
                            Positioned(
                              left: (facility.mapX * constraints.maxWidth) - 20,
                              top: (facility.mapY * constraints.maxHeight) - 20,
                              child: Semantics(
                                button: true,
                                label: '${facility.label}. ${facility.detail}',
                                child: IconButton.filledTonal(
                                  onPressed: () => _showFacilitySheet(facility),
                                  tooltip: facility.label,
                                  icon: Icon(facility.icon, size: 18),
                                ),
                              ),
                            ),
                          for (final exhibit in filteredExhibits)
                            Positioned(
                              left: (exhibit.mapX * constraints.maxWidth) - 24,
                              top: (exhibit.mapY * constraints.maxHeight) - 24,
                              child: Semantics(
                                button: true,
                                label:
                                    '${exhibit.name} in ${exhibit.zone}. Double tap for details.',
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
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 4,
            children: const [
              Chip(avatar: Icon(Icons.location_on, size: 16), label: Text('Exhibit')),
              Chip(avatar: Icon(Icons.door_front_door_outlined, size: 16), label: Text('Entrance')),
              Chip(avatar: Icon(Icons.wc, size: 16), label: Text('Toilets')),
              Chip(avatar: Icon(Icons.chair_outlined, size: 16), label: Text('Rest Area')),
              Chip(avatar: Icon(Icons.accessible, size: 16), label: Text('Accessible')),
            ],
          ),
        ],
        const SizedBox(height: 16),
        Text(
          'Exhibits (${filteredExhibits.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        for (final exhibit in filteredExhibits)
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
        const SizedBox(height: 12),
        Text(
          'Park Facilities (${filteredFacilities.length})',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        for (final facility in filteredFacilities)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: Icon(facility.icon, color: scheme.secondary),
              title: Text(facility.label),
              subtitle: Text(facility.detail),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showFacilitySheet(facility),
            ),
          ),
      ],
    );
  }
}

class _PublicPathsPainter extends CustomPainter {
  _PublicPathsPainter({
    required this.exhibits,
    required this.paths,
    required this.lineColor,
  });

  final List<Exhibit> exhibits;
  final List<PublicPath> paths;
  final Color lineColor;

  @override
  void paint(Canvas canvas, Size size) {
    final byId = {for (final e in exhibits) e.id: e};
    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    for (final path in paths) {
      final from = byId[path.fromExhibitId];
      final to = byId[path.toExhibitId];
      if (from == null || to == null) continue;
      canvas.drawLine(
        Offset(from.mapX * size.width, from.mapY * size.height),
        Offset(to.mapX * size.width, to.mapY * size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _PublicPathsPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor || oldDelegate.paths != paths;
}
