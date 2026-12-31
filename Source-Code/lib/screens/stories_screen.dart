import 'package:flutter/material.dart';

import '../models/animal.dart';
import '../models/story.dart';
import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

/// Displays each animal's species, licensed illustration placeholder, habitat,
/// conservation information, short story, simulated audio controls, and
/// all-ages visitor safety guidance.
class StoriesScreen extends StatefulWidget {
  const StoriesScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<StoriesScreen> createState() => _StoriesScreenState();
}

class _StoriesScreenState extends State<StoriesScreen> {
  String? _selectedAnimalId;
  bool _isPlayingSimulatedAudio = false;
  double _audioProgress = 0.0;
  bool _showTranscript = true;

  String _formatSeconds(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final animals = widget.repository.getAnimals();
    final stories = widget.repository.getStories();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final selectedAnimal = animals.firstWhere(
      (a) => a.id == _selectedAnimalId,
      orElse: () => animals.first,
    );

    AnimalStory? matchedStory;
    for (final story in stories) {
      if (story.animalId == selectedAnimal.id) {
        matchedStory = story;
        break;
      }
    }

    final durationSec = matchedStory?.audioDurationSeconds ?? 60;
    final currentSec = (_audioProgress * durationSec).round();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Animals & Daily Stories',
                style: textTheme.headlineSmall,
              ),
            ),
            const SimulatedBadge(label: 'Sample Profiles'),
          ],
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: animals.map((animal) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(animal.commonName),
                  selected: animal.id == selectedAnimal.id,
                  onSelected: (_) {
                    setState(() {
                      _selectedAnimalId = animal.id;
                      _isPlayingSimulatedAudio = false;
                      _audioProgress = 0.0;
                    });
                  },
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                image: true,
                label:
                    'Licensed illustration placeholder for ${selectedAnimal.commonName}',
                child: Container(
                  height: 150,
                  width: double.infinity,
                  color: scheme.primaryContainer,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _animalIcon(selectedAnimal),
                        size: 56,
                        color: scheme.onPrimaryContainer,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Licensed illustration placeholder',
                        style: textTheme.labelMedium?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            selectedAnimal.commonName,
                            style: textTheme.titleLarge,
                          ),
                        ),
                        Chip(
                          label: Text(selectedAnimal.conservationStatus),
                          backgroundColor: scheme.tertiaryContainer,
                        ),
                      ],
                    ),
                    Text(
                      'Species: ${selectedAnimal.scientificName}',
                      style: textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.landscape_outlined, size: 20, color: scheme.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('Habitat: ${selectedAnimal.habitat}'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.lightbulb_outline, size: 20, color: scheme.secondary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('Fun fact: ${selectedAnimal.funFact}'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  matchedStory?.title ?? 'About ${selectedAnimal.commonName}',
                  style: textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  matchedStory?.summary ??
                      'A gentle look at how ${selectedAnimal.commonName} lives and stays safe in the wild.',
                ),
                const SizedBox(height: 10),
                if (matchedStory != null)
                  for (final chapter in matchedStory.chapters)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(chapter),
                    )
                else
                  Text(
                    'Ask a ZooTrail keeper during feeding time to hear more stories about our ${selectedAnimal.commonName}!',
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.headphones, color: scheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Audio Guide',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const SimulatedBadge(label: 'Simulated Audio'),
                  ],
                ),
                const SizedBox(height: 8),
                Slider(
                  value: _audioProgress,
                  onChanged: (value) => setState(() => _audioProgress = value),
                  semanticFormatterCallback: (value) =>
                      '${(value * durationSec).round()} of $durationSec seconds',
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(_formatSeconds(currentSec)),
                    Text(_formatSeconds(durationSec)),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () {
                        setState(() {
                          _isPlayingSimulatedAudio = !_isPlayingSimulatedAudio;
                        });
                      },
                      icon: Icon(
                        _isPlayingSimulatedAudio ? Icons.pause : Icons.play_arrow,
                      ),
                      label: Text(
                        _isPlayingSimulatedAudio ? 'Pause preview' : 'Play preview',
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        setState(() => _showTranscript = !_showTranscript);
                      },
                      icon: const Icon(Icons.subtitles_outlined),
                      label: Text(
                        _showTranscript ? 'Hide transcript' : 'Show transcript',
                      ),
                    ),
                  ],
                ),
                if (_showTranscript) ...[
                  const SizedBox(height: 12),
                  Text(
                    matchedStory?.transcript ??
                        'Audio transcript preview for ${selectedAnimal.commonName}. Real narration files will be added in a future release.',
                    style: textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          color: scheme.secondaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.shield_outlined, color: scheme.onSecondaryContainer),
                    const SizedBox(width: 8),
                    Text(
                      'Visitor Safety Guidance',
                      style: textTheme.titleMedium?.copyWith(
                        color: scheme.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  '• Stay on marked public paths and behind viewing rails.\n'
                  '• Please do not tap on glass or feed the animals.\n'
                  '• Keep voices calm so shy animals feel comfortable.\n'
                  '• Wash hands at the nearest rest area after touching rails.',
                  style: TextStyle(color: scheme.onSecondaryContainer),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  IconData _animalIcon(Animal animal) {
    if (animal.id.contains('panda')) return Icons.forest;
    if (animal.id.contains('giraffe')) return Icons.wb_sunny_outlined;
    if (animal.id.contains('otter')) return Icons.water;
    return Icons.pets;
  }
}
