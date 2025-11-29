import 'dart:async';

import 'package:debouncer_throttler/debouncer_throttler.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Debouncer', () {
    test('should not execute callback immediately', () async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      debouncer.run(() {
        callCount++;
      });

      expect(callCount, 0);

      await Future.delayed(const Duration(milliseconds: 150));
      expect(callCount, 1);
    });

    test('should cancel previous call when called again', () async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      debouncer.run(() {
        callCount++;
      });

      await Future.delayed(const Duration(milliseconds: 50));

      debouncer.run(() {
        callCount++;
      });

      await Future.delayed(const Duration(milliseconds: 50));
      expect(callCount, 0, reason: 'First call should be cancelled');

      await Future.delayed(const Duration(milliseconds: 60));
      expect(callCount, 1, reason: 'Only second call should execute');
    });

    test('should only execute the last callback after multiple calls', () async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 100));
      var callCount = 0;
      var lastValue = 0;

      debouncer.run(() {
        callCount++;
        lastValue = 1;
      });

      debouncer.run(() {
        callCount++;
        lastValue = 2;
      });

      debouncer.run(() {
        callCount++;
        lastValue = 3;
      });

      await Future.delayed(const Duration(milliseconds: 150));

      expect(callCount, 1, reason: 'Only the last callback should execute');
      expect(lastValue, 3, reason: 'Should execute the last callback');
    });

    test('should execute callback after rapid successive calls stop', () async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      for (var i = 0; i < 10; i++) {
        debouncer.run(() {
          callCount++;
        });
        await Future.delayed(const Duration(milliseconds: 20));
      }

      expect(callCount, 0, reason: 'No callback should execute during rapid calls');

      await Future.delayed(const Duration(milliseconds: 150));
      expect(callCount, 1, reason: 'Should execute once after calls stop');
    });

    test('should handle zero duration', () async {
      final debouncer = Debouncer(duration: Duration.zero);
      var callCount = 0;

      debouncer.run(() {
        callCount++;
      });

      expect(callCount, 0);

      await Future.delayed(const Duration());
      expect(callCount, 1);
    });

    test('should handle callbacks that throw exceptions', () async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 100));
      var callCount = 0;
      Object? caughtError;

      runZonedGuarded(
        () {
          debouncer.run(() {
            callCount++;
            throw Exception('Test exception');
          });
        },
        (error, stack) {
          caughtError = error;
        },
      );

      await Future.delayed(const Duration(milliseconds: 150));

      expect(callCount, 1);
      expect(caughtError, isNotNull);
      expect(caughtError.toString(), contains('Test exception'));
    });

    test('should allow sequential debounced calls', () async {
      final debouncer = Debouncer(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      debouncer.run(() {
        callCount++;
      });

      await Future.delayed(const Duration(milliseconds: 150));
      expect(callCount, 1);

      debouncer.run(() {
        callCount++;
      });

      await Future.delayed(const Duration(milliseconds: 150));
      expect(callCount, 2);
    });
  });

  group('Throttler', () {
    test('should execute callback immediately on first call', () {
      final throttler = Throttler(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      throttler.run(() {
        callCount++;
      });

      expect(callCount, 1);
    });

    test('should ignore calls within throttle duration', () {
      final throttler = Throttler(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      throttler.run(() {
        callCount++;
      });

      throttler.run(() {
        callCount++;
      });

      throttler.run(() {
        callCount++;
      });

      expect(callCount, 1);
    });

    test('should execute callback after throttle duration has passed', () async {
      final throttler = Throttler(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      throttler.run(() {
        callCount++;
      });

      expect(callCount, 1);

      await Future.delayed(const Duration(milliseconds: 150));

      throttler.run(() {
        callCount++;
      });

      expect(callCount, 2);
    });

    test('should handle multiple throttle cycles correctly', () async {
      final throttler = Throttler(duration: const Duration(milliseconds: 50));
      var callCount = 0;

      // First call
      throttler.run(() {
        callCount++;
      });
      expect(callCount, 1);

      // Ignored calls
      throttler.run(() {
        callCount++;
      });
      expect(callCount, 1);

      // Wait for throttle duration
      await Future.delayed(const Duration(milliseconds: 60));

      // Second call should execute
      throttler.run(() {
        callCount++;
      });
      expect(callCount, 2);

      // Another ignored call
      throttler.run(() {
        callCount++;
      });
      expect(callCount, 2);

      // Wait again
      await Future.delayed(const Duration(milliseconds: 60));

      // Third call should execute
      throttler.run(() {
        callCount++;
      });
      expect(callCount, 3);
    });

    test('should handle zero duration', () {
      final throttler = Throttler(duration: Duration.zero);
      var callCount = 0;

      throttler.run(() {
        callCount++;
      });

      throttler.run(() {
        callCount++;
      });

      // With zero duration, both calls should execute
      expect(callCount, 2);
    });

    test('should handle callbacks that throw exceptions', () {
      final throttler = Throttler(duration: const Duration(milliseconds: 100));
      var callCount = 0;

      expect(
        () => throttler.run(() {
          callCount++;
          throw Exception('Test exception');
        }),
        throwsException,
      );

      expect(callCount, 1);

      // Next call should still be throttled
      throttler.run(() {
        callCount++;
      });

      expect(callCount, 1);
    });
  });
}
