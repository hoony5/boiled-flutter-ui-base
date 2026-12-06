import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_base/runtime.dart';

void main() {
  test('cadence aligns to the actual wall-clock boundary', () {
    final now = DateTime.utc(2026, 11, 25, 3, 4, 59, 750);
    expect(
      AppClockCadence.minute.sample(now),
      DateTime.utc(2026, 11, 25, 3, 4),
    );
    expect(AppClockCadence.second.sample(now), now);
    for (final cadence in AppClockCadence.values) {
      expect(cadence.delayUntilNext(now), const Duration(milliseconds: 250));
      expect(
        cadence.delayUntilNext(DateTime.utc(2026, 11, 25, 3, 5)),
        cadence.interval,
      );
    }
  });

  test('minute source emits only on boundaries and cancels cleanly', () async {
    late Future<void> cancellation;
    fakeAsync((time) {
      final anchor = DateTime.utc(2026, 11, 25, 3, 4, 10);
      DateTime now() => anchor.add(time.elapsed);
      final values = <DateTime>[];
      final sub = alignedAppClockTicks(
        AppClockCadence.minute,
        now: now,
      ).listen(values.add);
      time.flushMicrotasks();
      expect(values, [DateTime.utc(2026, 11, 25, 3, 4)]);
      time.elapse(const Duration(seconds: 49));
      expect(values, hasLength(1));
      time.elapse(const Duration(seconds: 1));
      expect(values, [
        DateTime.utc(2026, 11, 25, 3, 4),
        DateTime.utc(2026, 11, 25, 3, 5),
      ]);
      cancellation = sub.cancel();
      time.flushMicrotasks();
      expect(time.nonPeriodicTimerCount, 0);
      time.elapse(const Duration(minutes: 2));
      expect(values, hasLength(2));
    });
    await cancellation;
  });

  test('running seconds pause/resume without buffered stale ticks', () {
    fakeAsync((time) {
      final anchor = DateTime.utc(2026, 11, 25, 3, 4, 10, 250);
      DateTime now() => anchor.add(time.elapsed);
      final values = <DateTime>[];
      final stream = alignedAppClockTicks(AppClockCadence.second, now: now);
      final sub = stream.listen(values.add);
      time.flushMicrotasks();
      expect(values.single, now());
      time.elapse(const Duration(milliseconds: 750));
      expect(values.last, DateTime.utc(2026, 11, 25, 3, 4, 11));
      sub.pause();
      time.flushMicrotasks();
      expect(time.nonPeriodicTimerCount, 0);
      time.elapse(const Duration(seconds: 65));
      expect(values, hasLength(2));
      sub.resume();
      time.flushMicrotasks();
      expect(values, hasLength(3));
      expect(values.last, now());
      unawaited(sub.cancel());
      time.flushMicrotasks();
      final resumed = <DateTime>[];
      final again = stream.listen(resumed.add);
      time.flushMicrotasks();
      expect(resumed.single, now());
      unawaited(again.cancel());
      time.flushMicrotasks();
      expect(time.nonPeriodicTimerCount, 0);
    });
  });
}
