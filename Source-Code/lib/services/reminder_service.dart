import '../models/feeding_event.dart';

/// Represents a visitor's local opt-in reminder for a feeding session.
class FeedingReminder {
  const FeedingReminder({
    required this.eventId,
    required this.title,
    required this.timeLabel,
    required this.status,
    required this.isFromLiveUpdate,
  });

  final String eventId;
  final String title;
  final String timeLabel;
  final FeedingStatus status;

  /// Distinguishes live server updates from cached/offline snapshot data.
  final bool isFromLiveUpdate;
}

/// Result returned when syncing opted-in reminders against updated schedules.
class ReminderSyncResult {
  const ReminderSyncResult({
    required this.updatedEventIds,
    required this.cancelledEventIds,
    required this.notices,
  });

  final List<String> updatedEventIds;
  final List<String> cancelledEventIds;
  final List<String> notices;
}

/// Manages local opt-in feeding reminders and keeps them aligned with schedule changes.
class ReminderService {
  final Map<String, FeedingReminder> _reminders = <String, FeedingReminder>{};

  Map<String, FeedingReminder> get reminders => Map.unmodifiable(_reminders);

  bool isOptedIn(String eventId) => _reminders.containsKey(eventId);

  /// Opts the visitor in to a local reminder for [event].
  /// Cancelled events cannot be opted into.
  bool optIn(FeedingEvent event, {required bool isLiveUpdate}) {
    if (event.status == FeedingStatus.cancelled) {
      return false;
    }
    _reminders[event.id] = FeedingReminder(
      eventId: event.id,
      title: event.title,
      timeLabel: event.timeLabel,
      status: event.status,
      isFromLiveUpdate: isLiveUpdate,
    );
    return true;
  }

  void optOut(String eventId) {
    _reminders.remove(eventId);
  }

  /// Updates or cancels reminders whenever feeding schedules change.
  ReminderSyncResult syncWithSchedule(
    List<FeedingEvent> latestEvents, {
    required bool isLiveUpdate,
  }) {
    final updatedIds = <String>[];
    final cancelledIds = <String>[];
    final notices = <String>[];
    final sourceLabel = isLiveUpdate ? 'live update' : 'cached schedule';

    final byId = {for (final e in latestEvents) e.id: e};

    for (final eventId in _reminders.keys.toList()) {
      final existing = _reminders[eventId]!;
      final latest = byId[eventId];

      if (latest == null || latest.status == FeedingStatus.cancelled) {
        _reminders.remove(eventId);
        cancelledIds.add(eventId);
        notices.add(
          'Reminder cancelled for "${existing.title}" ($sourceLabel).',
        );
        continue;
      }

      final timeChanged = latest.timeLabel != existing.timeLabel;
      final statusChanged = latest.status != existing.status;

      if (timeChanged || statusChanged || latest.isSimulated == existing.isFromLiveUpdate) {
        _reminders[eventId] = FeedingReminder(
          eventId: latest.id,
          title: latest.title,
          timeLabel: latest.timeLabel,
          status: latest.status,
          isFromLiveUpdate: isLiveUpdate,
        );
        updatedIds.add(eventId);
        notices.add(
          'Reminder updated for "${latest.title}" to ${latest.timeLabel.isEmpty ? 'unconfirmed time' : latest.timeLabel} ($sourceLabel).',
        );
      }
    }

    return ReminderSyncResult(
      updatedEventIds: updatedIds,
      cancelledEventIds: cancelledIds,
      notices: notices,
    );
  }
}
