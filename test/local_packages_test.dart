import 'package:stacked_cli/src/commands/create/create_app_command.dart';
import 'package:test/test.dart';

void main() {
  group('localPackagesOverrides -', () {
    test('contains all five path entries', () {
      final yaml = localPackagesOverrides('/ws');

      expect(yaml, contains('dependency_overrides:'));
      expect(yaml, contains('  stacked:\n    path: /ws/stacked\n'));
      expect(yaml, contains('  stacked_shared:\n    path: /ws/core\n'));
      expect(yaml, contains('  stacked_services:\n    path: /ws/services\n'));
      expect(yaml, contains('  stacked_generator:\n    path: /ws/generator\n'));
      expect(
          yaml,
          contains(
              '  stacked_test:\n    path: /ws/core/packages/stacked_test\n'));
    });

    test('normalizes the workspace path', () {
      expect(localPackagesOverrides('/a/b/../ws/'),
          contains('path: /a/ws/stacked\n'));
    });

    test('starts with a blank line and the marker comment', () {
      expect(
          localPackagesOverrides('/ws'),
          startsWith(
              '\n# Local Stacked checkouts (stacked create app --local-packages)\n'));
    });
  });
}
