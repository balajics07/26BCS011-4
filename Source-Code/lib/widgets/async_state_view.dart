import 'package:flutter/material.dart';

enum ViewStateMode { ready, loading, empty, offline, error }

/// Consistent loading, empty, offline, and error state views for ZooTrail.
class AsyncStateView extends StatelessWidget {
  const AsyncStateView({
    super.key,
    required this.mode,
    required this.title,
    required this.onRetry,
  });

  final ViewStateMode mode;
  final String title;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    switch (mode) {
      case ViewStateMode.loading:
        return Center(
          child: Semantics(
            liveRegion: true,
            label: 'Loading $title',
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(),
                const SizedBox(height: 16),
                Text('Loading $title...', style: textTheme.titleMedium),
              ],
            ),
          ),
        );
      case ViewStateMode.empty:
        return _StateCard(
          icon: Icons.inbox_outlined,
          iconColor: scheme.secondary,
          heading: 'Nothing here yet',
          message: 'No items are currently available for $title.',
          actionLabel: 'Reload',
          onAction: onRetry,
        );
      case ViewStateMode.offline:
        return _StateCard(
          icon: Icons.wifi_off,
          iconColor: scheme.tertiary,
          heading: 'You are offline',
          message:
              'Showing offline-friendly mode. Live keeper updates will resume once you reconnect.',
          actionLabel: 'Return to offline data',
          onAction: onRetry,
        );
      case ViewStateMode.error:
        return _StateCard(
          icon: Icons.error_outline,
          iconColor: scheme.error,
          heading: 'Something went wrong',
          message: 'Could not load $title right now. Please try again.',
          actionLabel: 'Try again',
          onAction: onRetry,
        );
      case ViewStateMode.ready:
        return const SizedBox.shrink();
    }
  }
}

class _StateCard extends StatelessWidget {
  const _StateCard({
    required this.icon,
    required this.iconColor,
    required this.heading,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final IconData icon;
  final Color iconColor;
  final String heading;
  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 48, color: iconColor),
                const SizedBox(height: 12),
                Text(heading, style: textTheme.titleLarge, textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onAction,
                  icon: const Icon(Icons.refresh),
                  label: Text(actionLabel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
