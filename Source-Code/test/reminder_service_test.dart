import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/models/feeding_event.dart';
import 'package:rainwater_calculator/services/reminder_service.dart';

void main() {
  FeedingEvent makeEvent({
    String id = 'feed-1',
    String time = '10:30 AM',
    FeedingStatus status = FeedingStatus.scheduled,
  }) {
    return FeedingEvent(
      id: id,
      exhibitId: 'savanna-plains',
      title: 'Giraffe Browse',
      keeperName: 'Keeper Arjun',
      timeLabel: time,
      zone: 'Savanna',
      status: status,
      notes: 'Upper viewing deck.',
    );
  }

  group('ReminderService', () {
    test('allows opt-in for active events and blocks cancelled events', () {
      final service = ReminderService();
      expect(service.optIn(makeEvent(), isLiveUpdate: false), isTrue);
      expect(service.isOptedIn('feed-1'), isTrue);

      final cancelled = makeEvent(id: 'feed-2', status: FeedingStatus.cancelled);
      expect(service.optIn(cancelled, isLiveUpdate: true), isFalse);
      expect(service.isOptedIn('feed-2'), isFalse);
    });

    test('updates reminder when schedule is delayed and labels live vs cached', () {
      final service = ReminderService();
      service.optIn(makeEvent(), isLiveUpdate: false);

      final delayed = makeEvent(time: '11:00 AM', status: FeedingStatus.delayed);
      final result = service.syncWithSchedule([delayed], isLiveUpdate: true);

      expect(result.updatedEventIds, ['feed-1']);
      expect(result.notices.first, contains('live update'));
      expect(service.reminders['feed-1']!.timeLabel, '11:00 AM');
      expect(service.reminders['feed-1']!.isFromLiveUpdate, isTrue);
    });

    test('cancels reminder automatically when event is cancelled', () {
      final service = ReminderService();
      service.optIn(makeEvent(), isLiveUpdate: false);

      final cancelled = makeEvent(status: FeedingStatus.cancelled);
      final result = service.syncWithSchedule([cancelled], isLiveUpdate: false);

      expect(result.cancelledEventIds, ['feed-1']);
      expect(result.notices.first, contains('cached schedule'));
      expect(service.isOptedIn('feed-1'), isFalse);
    });
  });
}
