import 'dart:async';

import 'package:flutter/foundation.dart' show VoidCallback;

/// A simple debouncer that ensures a callback is only called after a specified
/// duration has passed since the last call.
///
/// Note that this is a general debouncer and is not tied to the function itself.
/// As such, multiple different functions can be debounced with the same
/// [Debouncer].
class Debouncer {
  Debouncer({required this.duration});

  /// The duration to wait before executing the callback.
  final Duration duration;
  Timer? _timer;

  /// Calls the provided [callback] after the specified [duration] has passed
  /// since the last call to this method.
  ///
  /// If this method is called again before the duration has passed,
  /// the previous call is cancelled and rescheduled.
  void run(VoidCallback callback) {
    if (_timer != null) _timer!.cancel();
    _timer = Timer(duration, callback);
  }
}

/// A simple throttler that ensures a callback is not called more than once
/// within a specified duration.
///
/// Note that this is a general throttler and is not tied to the function itself.
/// As such, multiple different functions can be throttled with the same [Throttler].
class Throttler {
  Throttler({required this.duration});

  /// The minimum duration between successive calls to the callback.
  final Duration duration;
  int? _lastRun;

  /// Runs the provided [callback] if the specified [duration] has passed
  /// since the last time it was run.
  ///
  /// If the [callback] is called again before the duration has passed,
  /// it will be ignored.
  void run(VoidCallback callback) {
    final lastRun = _lastRun;
    final now = DateTime.now().millisecondsSinceEpoch;

    if (lastRun != null && now - lastRun < duration.inMilliseconds) return;

    _lastRun = now;
    callback();
  }
}
