import 'dart:async';

/// Display cadence, independent of the feature and its rendering lifecycle.
enum AppClockCadence {
  second(Duration(seconds: 1)),
  minute(Duration(minutes: 1));

  const AppClockCadence(this.interval);
  final Duration interval;

  DateTime sample(DateTime value) {
    final utc = value.toUtc();
    if (this == second) return utc;
    return DateTime.utc(utc.year, utc.month, utc.day, utc.hour, utc.minute);
  }

  /// Align to the actual UTC wall-clock boundary, not the subscription time.
  Duration delayUntilNext(DateTime value) => Duration(
    microseconds:
        interval.inMicroseconds -
        value.microsecondsSinceEpoch % interval.inMicroseconds,
  );
}

/// A cold, repeatable wall-clock stream. Each subscription has at most one
/// scheduled timer. Pausing/cancelling stops the timer; resuming immediately
/// samples the current clock instead of replaying buffered, stale ticks.
Stream<DateTime> alignedAppClockTicks(
  AppClockCadence cadence, {
  DateTime Function()? now,
}) {
  final readNow = now ?? DateTime.now;
  return Stream<DateTime>.multi((controller) {
    Timer? timer;
    DateTime? last;

    void stop() {
      timer?.cancel();
      timer = null;
    }

    void publishAndSchedule() {
      stop();
      if (controller.isPaused || controller.isClosed) return;
      final instant = readNow().toUtc();
      final value = cadence.sample(instant);
      if (last != value) {
        last = value;
        controller.add(value);
      }
      timer = Timer(cadence.delayUntilNext(instant), publishAndSchedule);
    }

    controller.onPause = stop;
    controller.onResume = publishAndSchedule;
    controller.onCancel = stop;
    publishAndSchedule();
  });
}
