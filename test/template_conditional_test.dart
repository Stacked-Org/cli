import 'package:stacked_cli/src/services/template_service.dart';
import 'package:test/test.dart';

void main() {
  group('shouldSkipJourneyTemplate -', () {
    test('skips journeys and fixtures of non-app templates without a harness',
        () {
      expect(
        shouldSkipJourneyTemplate(
            'test/behavior/generic_journey_test.dart.stk', 'view', false),
        isTrue,
      );
      expect(
        shouldSkipJourneyTemplate(
            'test/fixtures/generic_service_fixture.dart.stk', 'service', false),
        isTrue,
      );
    });

    test('writes them when the harness exists', () {
      expect(
        shouldSkipJourneyTemplate(
            'test/behavior/generic_journey_test.dart.stk', 'view', true),
        isFalse,
      );
      expect(
        shouldSkipJourneyTemplate(
            'test/fixtures/generic_service_fixture.dart.stk', 'service', true),
        isFalse,
      );
    });

    test('never skips app template files', () {
      expect(
        shouldSkipJourneyTemplate(
            'test/behavior/home_journey_test.dart.stk', 'app', false),
        isFalse,
      );
      expect(
        shouldSkipJourneyTemplate(
            'test/fixtures/fixtures.dart.stk', 'app', false),
        isFalse,
      );
    });

    test('never skips other test files', () {
      expect(
        shouldSkipJourneyTemplate(
            'test/viewmodels/generic_viewmodel_test.dart.stk', 'view', false),
        isFalse,
      );
      expect(
        shouldSkipJourneyTemplate(
            'lib/ui/views/generic/generic_view.dart.stk', 'view', false),
        isFalse,
      );
    });
  });
}
