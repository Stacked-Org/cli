import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mockito/mockito.dart';
import 'package:stacked_cli/src/locator.dart';
import 'package:stacked_cli/src/services/pub_service.dart';
import 'package:test/test.dart';

import '../helpers/test_helpers.dart';

http.Client _pubDev(List<Map<String, Object?>> versions, {int status = 200}) {
  return MockClient((request) async {
    expect(request.url.toString(), 'https://pub.dev/api/packages/stacked_cli');
    return http.Response(jsonEncode({'versions': versions}), status);
  });
}

const _published = [
  {'version': '1.15.8'},
  {'version': '2.0.0-beta.0'},
  {'version': '2.0.0-beta.1'},
];

void main() {
  group('PubService -', () {
    setUp(() => registerServices());
    tearDown(() => locator.reset());

    void installed(String version) {
      final process = getAndRegisterProcessService();
      when(process.runPubGlobalList())
          .thenAnswer((_) async => ['stacked_cli $version']);
    }

    group('isPrerelease -', () {
      test('is true for a beta', () {
        expect(PubService.isPrerelease('2.0.0-beta.1'), isTrue);
      });

      test('is false for a stable version or text that is not a version', () {
        expect(PubService.isPrerelease('1.15.8'), isFalse);
        expect(PubService.isPrerelease('Not available'), isFalse);
      });
    });

    group('newestVersion -', () {
      test('picks the newest beta over an older beta and stable', () {
        expect(
          PubService.newestVersion(['1.15.8', '2.0.0-beta.0', '2.0.0-beta.1']),
          '2.0.0-beta.1',
        );
      });

      test('picks the stable release that follows the betas', () {
        expect(
          PubService.newestVersion(['2.0.0-beta.1', '2.0.0', '1.15.8']),
          '2.0.0',
        );
      });

      test('ignores text that is not a version', () {
        expect(PubService.newestVersion(['oops', '1.2.3']), '1.2.3');
      });
    });

    group('beta install -', () {
      test('is up to date on the newest beta', () async {
        installed('2.0.0-beta.1');
        final service = PubService(client: _pubDev(_published));
        expect(await service.hasLatestVersion(), isTrue);
        expect(await service.getLatestVersion(), '2.0.0-beta.1');
      });

      test('updates to a newer beta', () async {
        installed('2.0.0-beta.0');
        final service = PubService(client: _pubDev(_published));
        expect(await service.hasLatestVersion(), isFalse);
        expect(await service.getUpdateVersion(), '2.0.0-beta.1');
      });

      test('ignores retracted versions', () async {
        installed('2.0.0-beta.1');
        final service = PubService(
          client: _pubDev([
            ..._published,
            {'version': '2.0.0-beta.2', 'retracted': true},
          ]),
        );
        expect(await service.hasLatestVersion(), isTrue);
      });

      test('counts as up to date when pub.dev fails', () async {
        installed('2.0.0-beta.0');
        final service = PubService(client: _pubDev([], status: 500));
        expect(await service.hasLatestVersion(), isTrue);
      });
    });

    test('a stable install updates with pub\'s default version', () async {
      installed('1.15.8');
      final service = PubService(client: _pubDev(_published));
      expect(await service.getUpdateVersion(), isNull);
    });
  });
}
