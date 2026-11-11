import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:stacked_cli/src/commands/skills/skills_command.dart';
import 'package:test/test.dart';

final _templates = p.join('lib', 'src', 'templates', 'app');

File _file(String type, String path) => File(p.join(_templates, type, path));

void main() {
  group('agent docs -', () {
    for (final path in kSkillsTemplatePaths) {
      test('$path is identical in the mobile and web templates', () {
        final mobile = _file('mobile', path);
        final web = _file('web', path);

        expect(mobile.existsSync(), isTrue, reason: 'missing in mobile');
        expect(web.existsSync(), isTrue, reason: 'missing in web');
        expect(web.readAsBytesSync(), mobile.readAsBytesSync());
      });
    }
  });

  group('test setup -', () {
    for (final type in ['mobile', 'web']) {
      for (final path in [
        ...kHarnessTemplatePaths,
        'test/behavior/home_journey_test.dart.stk',
      ]) {
        test('$type template has $path', () {
          expect(_file(type, path).existsSync(), isTrue);
        });
      }

      test('$type pubspec depends on stacked_test', () {
        expect(
          _file(type, 'pubspec.yaml.stk').readAsStringSync(),
          contains('stacked_test: ^0.1.0'),
        );
      });

      test('$type golden test is where create app generates baselines', () {
        expect(
          _file(type, 'test/goldens/home_view_golden_test.dart.stk')
              .existsSync(),
          isTrue,
        );
        expect(
          Directory(p.join(_templates, type, 'test', 'golden')).existsSync(),
          isFalse,
        );
      });
    }

    test('web harness boots the router v2 app at desktop size', () {
      final harness = _file('web', 'test/harness.dart.stk').readAsStringSync();

      expect(harness, contains('setupLocator(stackedRouter: stackedRouter)'));
      expect(harness, contains('{{{relativeRouterFilePath}}}'));
      expect(harness, contains('surfaceSize: const Size(1280, 800)'));
      expect(harness, contains('devicePixelRatio: 1.0'));
    });

    test('web home journey file has more than one journey', () {
      final journeys = RegExp(r"\bjourney\(")
          .allMatches(_file('web', 'test/behavior/home_journey_test.dart.stk')
              .readAsStringSync())
          .length;

      expect(journeys, greaterThanOrEqualTo(2));
    });
  });
}
