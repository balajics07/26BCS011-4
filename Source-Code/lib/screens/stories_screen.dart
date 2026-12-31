import 'package:flutter/material.dart';

import '../repositories/zoo_repository.dart';
import '../widgets/simulated_badge.dart';

/// Animal-of-the-Day stories screen with accessible simulated audio guide transcript.
class StoriesScreen extends StatefulWidget {
  const StoriesScreen({super.key, required this.repository});

  final ZooRepository repository;

  @override
  State<StoriesScreen> createState() => _StoriesScreenState();
}

class _StoriesScreenState extends State<StoriesScreen> {
  bool _isPlayingSimulatedAudio = false;
  bool _showTranscript = true;

  @override
  Widget build(BuildContext context) {
    final stories = widget.repository.getStories();
    final featured = stories.first;
    final scheme = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                featured.dateLabel,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            const SimulatedBadge(label: 'Sample Story'),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          color: scheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  featured.title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: scheme.onPrimaryContainer,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  featured.summary,
                  style: TextStyle(color: scheme.onPrimaryContainer),
                ),
                const SizedBox(height: 12),
                for (final chapter in featured.chapters)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      chapter,
                      style: TextStyle(color: scheme.onPrimaryContainer),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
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
                        'Audio Guide (${featured.audioDurationSeconds}s)',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const SimulatedBadge(label: 'Simulated Audio'),
                  ],
                ),
                const SizedBox(height: 10),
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
                    featured.transcript,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
