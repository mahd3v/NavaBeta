import 'dart:typed_data';

import 'package:flutify_app/services/eme/fairplay.dart';
import 'package:flutify_app/services/eme/license_client.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// When the Spotify license endpoint rate-limits (429): exactly one
/// request is sent, the refusal is reported right away with the remaining
/// cooldown, and nothing is sent during the cooldown. Extra requests
/// (other endpoints, hls.js key retries, an immediate resend when the
/// cooldown ends) only keep the limit going behind a VPN, where it
/// follows the account / shared exit IP (seen on a real phone).
void main() {
  setUp(() => debugUseFairPlayOverride = false);
  tearDown(() => debugUseFairPlayOverride = null);

  WidevineLicenseClient client(
    List<int> statuses,
    List<DateTime> calls, {
    Duration backoff = const Duration(milliseconds: 80),
    Duration hold = const Duration(seconds: 1),
  }) => WidevineLicenseClient(
    webToken: () async => 'tok',
    clientToken: () async => 'ct',
    hosts: const ['spclient.wg.spotify.com'],
    throttleBackoff: backoff,
    maxThrottleHold: hold,
    client: MockClient((req) async {
      calls.add(DateTime.now());
      final status = statuses.removeAt(0);
      return http.Response.bytes(status == 200 ? [1, 2, 3] : const [], status);
    }),
  );

  test('429 只发一次请求、立刻报告并带上剩余冷却', () async {
    final calls = <DateTime>[];
    final c = client([429, 200], calls);
    await expectLater(
      c.postLicense(Uint8List.fromList([9])),
      throwsA(
        isA<LicenseHttpException>()
            .having((e) => e.isThrottled, 'throttled', isTrue)
            .having(
              (e) => e.retryAfter,
              'retryAfter',
              greaterThan(Duration.zero),
            ),
      ),
    );
    expect(calls, hasLength(1), reason: '被拒的请求不在冷却结束时自动重发');
    expect(c.isThrottled, isTrue);
    // After the cooldown the next (playback-layer) attempt goes through.
    await Future<void>.delayed(const Duration(milliseconds: 120));
    expect(await c.postLicense(Uint8List(1)), [1, 2, 3]);
    expect(c.isThrottled, isFalse, reason: '成功后清除冷却');
  });

  test('冷却超过挂起上限：直接报限流，不再打到 Spotify', () async {
    final calls = <DateTime>[];
    final c = client(
      [429, 200],
      calls,
      backoff: const Duration(seconds: 5),
      hold: const Duration(milliseconds: 50),
    );
    await expectLater(
      c.postLicense(Uint8List(1)),
      throwsA(
        isA<LicenseHttpException>().having(
          (e) => e.isThrottled,
          'throttled',
          isTrue,
        ),
      ),
    );
    expect(c.isThrottled, isTrue);
    await expectLater(
      c.postLicense(Uint8List(1)),
      throwsA(
        isA<LicenseHttpException>().having((e) => e.statusCode, 'status', 429),
      ),
    );
    expect(calls, hasLength(1), reason: '冷却期内的第二次调用不发请求');
  });

  test('冷却期间连着换歌：只有当前这首会在冷却结束后发请求', () async {
    final calls = <DateTime>[];
    final c = client([429, 200], calls);
    var current = 1;
    Future<Uint8List> request(int track) =>
        c.postLicense(Uint8List(1), isWanted: () => current == track);

    final skipped = <Future<void>>[
      expectLater(request(1), throwsA(isA<LicenseHttpException>())),
    ];
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(c.isThrottled, isTrue);
    for (current = 2; current < 5; current++) {
      skipped.add(
        expectLater(request(current), throwsA(isA<LicenseNotWantedException>())),
      );
    }
    final last = request(current);
    await Future.wait(skipped);
    expect(await last, [1, 2, 3]);
    expect(calls, hasLength(2), reason: '第一次被限流，之后只剩当前这首');
  });

  test('同时发出的几个请求都被限流：只算一次，冷却不会叠加变长', () async {
    final calls = <DateTime>[];
    final c = client(
      [429, 429, 429, 200],
      calls,
      backoff: const Duration(milliseconds: 300),
      hold: Duration.zero,
    );
    await Future.wait([
      for (var i = 0; i < 3; i++)
        expectLater(
          c.postLicense(Uint8List(1)),
          throwsA(isA<LicenseHttpException>()),
        ),
    ]);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(c.isThrottled, isFalse, reason: '叠加的话要等 1.2 秒');
    expect(await c.postLicense(Uint8List(1)), [1, 2, 3]);
  });

  test('非 429 的错误照常抛出、不进入冷却', () async {
    final calls = <DateTime>[];
    final c = client([403], calls);
    await expectLater(
      c.postLicense(Uint8List(1)),
      throwsA(
        isA<LicenseHttpException>().having((e) => e.statusCode, 'status', 403),
      ),
    );
    expect(c.isThrottled, isFalse);
    expect(calls, hasLength(1));
  });

  test('证书只取一次；license 被拒（非限流）后重新取', () async {
    final calls = <DateTime>[];
    final c = client([200, 200, 403, 200], calls);
    await c.fetchCert();
    await c.fetchCert();
    expect(calls, hasLength(1), reason: '第二次用缓存');
    await c.postLicense(Uint8List(1));
    await c.fetchCert();
    expect(calls, hasLength(2), reason: 'license 成功不清证书缓存');
    await expectLater(
      c.postLicense(Uint8List(1)),
      throwsA(isA<LicenseHttpException>()),
    );
    await c.fetchCert();
    expect(calls, hasLength(4), reason: '被拒后重新取证书');
  });

  group('多个入口', () {
    const hosts = ['a.test', 'b.test', 'c.test', 'd.test'];

    WidevineLicenseClient multi(Set<String> limited, List<String> calls) {
      return WidevineLicenseClient(
        webToken: () async => 'tok',
        clientToken: () async => 'ct',
        hosts: hosts,
        throttleBackoff: const Duration(milliseconds: 200),
        maxThrottleHold: Duration.zero,
        client: MockClient((req) async {
          calls.add(req.url.host);
          // Keeps the endpoints' rate-limit times apart, so the order they
          // are retried in is well defined.
          await Future<void>.delayed(const Duration(milliseconds: 2));
          final ok = !limited.contains(req.url.host);
          return http.Response.bytes(ok ? [7] : const [], ok ? 200 : 429);
        }),
      );
    }

    test('入口被限流：不换入口再问，只发一次请求', () async {
      final calls = <String>[];
      final c = multi(const {'a.test'}, calls);
      await expectLater(
        c.postLicense(Uint8List(1)),
        throwsA(isA<LicenseHttpException>()),
      );
      expect(calls, ['a.test'], reason: '限流跟账号/出口 IP 走，换入口只会加重');
      expect(c.isThrottled, isTrue);
    });

    test('入口全被限流：每轮只试一个并轮换', () async {
      final calls = <String>[];
      final c = multi(hosts.toSet(), calls);
      Future<void> refused() async {
        await expectLater(
          c.postLicense(Uint8List(1)),
          throwsA(isA<LicenseHttpException>()),
        );
      }

      await refused();
      expect(calls, ['a.test'], reason: '每轮只发一次请求');
      await refused();
      expect(calls, hasLength(1), reason: '冷却期内不发请求');
      await Future<void>.delayed(const Duration(milliseconds: 260));
      await refused();
      expect(calls, hasLength(2), reason: '连续限流后每次只试一个');
      expect(calls.last, 'b.test', reason: '没被限流过的入口先试');
      await Future<void>.delayed(const Duration(milliseconds: 460));
      await refused();
      expect(calls, hasLength(3));
      expect(calls.last, 'c.test', reason: '没被限流过的入口先试');
    });
  });
}
