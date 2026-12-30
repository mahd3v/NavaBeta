import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutify_app/models/playback_retry.dart';
import 'package:flutify_app/models/track_playback_exception.dart';
import 'package:flutify_app/services/audio/audio_engine.dart';
import 'package:flutify_app/services/network/network_failure.dart';
import 'package:flutify_app/services/playback/playback_retry_controller.dart';
import 'package:flutter_test/flutter_test.dart';

/// A track whose license request Spotify rate-limits (429) is reloaded on its
/// own, on a schedule and budget separate from connection failures.
void main() {
  const throttled = EmePlaybackException('license', licenseThrottled: true);

  test('isLicenseThrottled 认得包在播放失败里的限流', () {
    const wrapped = TrackPlaybackException(
      TrackPlaybackFailure.network,
      'x',
      throttled,
    );
    expect(isLicenseThrottled(wrapped), isTrue);
    expect(isLicenseThrottled(const EmePlaybackException('x')), isFalse);
    expect(isConnectionFailure(wrapped), isFalse);
  });

  test('限流：按 15/30/45/60 秒等，加载成功不退次数，用完才放弃', () {
    fakeAsync((async) {
      final retry = PlaybackRetryController();
      Future<bool> wait() {
        return retry.waitForRetry(throttled, isCurrentGeneration: () => true);
      }

      for (var i = 1; i <= PlaybackRetry.throttleLimit; i++) {
        bool? result;
        unawaited(wait().then((v) => result = v));
        async.flushMicrotasks();
        final delay = Duration(seconds: i < 4 ? i * 15 : 60);
        expect(retry.notifier.value?.throttled, isTrue);
        expect(retry.notifier.value?.attempt, i);
        expect(retry.notifier.value?.delay, delay);
        async.elapse(delay - const Duration(seconds: 1));
        expect(result, isNull);
        async.elapse(const Duration(seconds: 1));
        expect(result, isTrue);
        // The reload itself succeeds every time (the rate limit only shows
        // later): that must not hand the retries back.
        retry.resetAll();
      }

      bool? spent;
      unawaited(wait().then((v) => spent = v));
      async.flushMicrotasks();
      expect(spent, isFalse);

      // Pressing play again starts over.
      retry.resetForNewAttempt();
      unawaited(wait());
      async.flushMicrotasks();
      expect(retry.notifier.value?.attempt, 1);
      retry.dispose();
    });
  });

  test('限流带 Retry-After：等服务器说的时间，不按自己的表', () {
    fakeAsync((async) {
      final retry = PlaybackRetryController();
      const asked = EmePlaybackException(
        'license',
        licenseThrottled: true,
        licenseRetryAfter: Duration(minutes: 3),
      );
      bool? result;
      unawaited(
        retry
            .waitForRetry(asked, isCurrentGeneration: () => true)
            .then((v) => result = v),
      );
      async.flushMicrotasks();
      expect(retry.notifier.value?.delay, const Duration(minutes: 3));
      async.elapse(const Duration(seconds: 15));
      expect(result, isNull, reason: '15 秒就再问只会延长限流');
      async.elapse(const Duration(minutes: 3));
      expect(result, isTrue);
      retry.dispose();
    });
  });
}
