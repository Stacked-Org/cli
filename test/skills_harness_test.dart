import 'package:stacked_cli/src/commands/skills/skills_command.dart';
import 'package:test/test.dart';

const _mobileLocator = '''
Future<void> setupLocator({
  String? environment,
  EnvironmentFilter? environmentFilter,
}) async {
  locator.registerLazySingleton(() => NavigationService());
}
''';

const _routerV2Locator = '''
Future<void> setupLocator(
    {String? environment,
    EnvironmentFilter? environmentFilter,
    StackedRouterWeb? stackedRouter}) async {
  locator.registerLazySingleton(() => RouterService());
  locator<RouterService>().setRouter(stackedRouter);
}
''';

void main() {
  group('isRouterV2Locator -', () {
    test('is true when setupLocator takes a stackedRouter', () {
      expect(isRouterV2Locator(_routerV2Locator), isTrue);
    });

    test('is false for a Navigator 1 locator', () {
      expect(isRouterV2Locator(_mobileLocator), isFalse);
    });

    test('ignores stackedRouter outside the setupLocator parameters', () {
      expect(
        isRouterV2Locator('''
void setupLocator() {}
final stackedRouter = 1;
'''),
        isFalse,
      );
    });

    test('is false when there is no setupLocator', () {
      expect(isRouterV2Locator('// empty'), isFalse);
    });
  });

  group('harnessTemplateTypeFor -', () {
    test('picks web for a router v2 app', () {
      expect(harnessTemplateTypeFor(_routerV2Locator), 'web');
    });

    test('picks mobile for a Navigator 1 app', () {
      expect(harnessTemplateTypeFor(_mobileLocator), 'mobile');
    });

    test('falls back to mobile when the locator file is missing', () {
      expect(harnessTemplateTypeFor(null), 'mobile');
    });
  });

  test('the harness next step points at existing-app.md', () {
    expect(
      kHarnessNextStep,
      'Next: follow .claude/skills/stacked/existing-app.md to match test/harness.dart to this app and fake its services.',
    );
  });
}
