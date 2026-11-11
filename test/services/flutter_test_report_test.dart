import 'dart:convert';

import 'package:stacked_cli/src/commands/test/test_command.dart';
import 'package:stacked_cli/src/services/flutter_test_service.dart';
import 'package:test/test.dart';

String _start(int id, String name, {bool skip = false}) => jsonEncode({
      'test': {
        'id': id,
        'name': name,
        'suiteID': 0,
        'groupIDs': [],
        'metadata': {'skip': skip, 'skipReason': null},
      },
      'type': 'testStart',
      'time': 10,
    });

String _done(
  int id, {
  String result = 'success',
  bool skipped = false,
  bool hidden = false,
}) =>
    jsonEncode({
      'testID': id,
      'result': result,
      'skipped': skipped,
      'hidden': hidden,
      'type': 'testDone',
      'time': 20,
    });

String _error(int id, String error, String stackTrace) => jsonEncode({
      'testID': id,
      'error': error,
      'stackTrace': stackTrace,
      'isFailure': true,
      'type': 'error',
      'time': 15,
    });

String _print(int id, String message) => jsonEncode({
      'testID': id,
      'messageType': 'print',
      'message': message,
      'type': 'print',
      'time': 12,
    });

FlutterTestReport _feed(List<String> lines) {
  final report = FlutterTestReport();
  lines.forEach(report.addLine);
  return report;
}

void main() {
  group('FlutterTestReport -', () {
    test('counts a passing test', () {
      final report = _feed([_start(1, 'adds'), _done(1)]);

      expect(report.passed, 1);
      expect(report.failed, 0);
      expect(report.skipped, 0);
      expect(report.failures, isEmpty);
    });

    test('records a failing test with its errors and first stack trace', () {
      final report = _feed([
        _start(1, 'shows the dialog'),
        _error(1, 'first problem', 'trace one'),
        _error(1, 'second problem', 'trace two'),
        _done(1, result: 'failure'),
      ]);

      expect(report.passed, 0);
      expect(report.failed, 1);
      expect(report.failures, hasLength(1));
      expect(report.failures.single.name, 'shows the dialog');
      expect(report.failures.single.message, 'first problem\n\nsecond problem');
      expect(report.failures.single.stackTrace, 'trace one');
    });

    test('uses the printed exception when flutter_test only says see logs', () {
      final printed = '══╡ EXCEPTION CAUGHT BY FLUTTER TEST FRAMEWORK ╞═══\n'
          'The following TestFailure was thrown running a test:\n'
          '✗ No action "nope" on HomeViewModel.\n'
          '  node:      HomeViewModel (route, /home-view)\n'
          '\n'
          'When the exception was thrown, this was the stack:\n#0 fail';
      final report = _feed([
        _start(1, 'fails'),
        _print(1, printed),
        _error(
            1,
            'Test failed. See exception logs above.\nThe test description was: fails',
            ''),
        _done(1, result: 'failure'),
      ]);

      expect(
        report.failures.single.message,
        '✗ No action "nope" on HomeViewModel.\n'
        '  node:      HomeViewModel (route, /home-view)',
      );
    });

    test('keeps the generic message when no exception was printed', () {
      final report = _feed([
        _start(1, 'fails'),
        _error(1, 'Test failed. See exception logs above.', ''),
        _done(1, result: 'failure'),
      ]);

      expect(report.failures.single.message, contains('See exception logs'));
    });

    test('counts a skipped test', () {
      final report = _feed([
        _start(1, 'later', skip: true),
        _done(1, skipped: true),
      ]);

      expect(report.skipped, 1);
      expect(report.passed, 0);
      expect(report.failed, 0);
    });

    test('ignores hidden loading tests that have no errors', () {
      final report = _feed([
        _start(1, 'loading test/a_test.dart'),
        _done(1, hidden: true),
      ]);

      expect(report.passed, 0);
      expect(report.failed, 0);
      expect(report.failures, isEmpty);
    });

    test('counts a hidden loading test with errors as a failure', () {
      final report = _feed([
        _start(1, 'loading test/a_test.dart'),
        _error(1, 'Failed to load "test/a_test.dart": compile error', 'trace'),
        _done(1, result: 'error', hidden: true),
      ]);

      expect(report.failed, 1);
      expect(report.loadFailures, 1);
      expect(report.ranAnyTests, isFalse);
      expect(report.failures.single.name, 'loading test/a_test.dart');
      expect(report.failures.single.message, contains('compile error'));
    });

    test('collects print events in order', () {
      final report = _feed([
        _start(1, 'prints'),
        _print(1, 'one'),
        _print(1, 'STACKED_EXPLORE {"done":true}'),
        _done(1),
      ]);

      expect(report.prints, ['one', 'STACKED_EXPLORE {"done":true}']);
    });

    test('keeps lines that are not JSON in rawOutput', () {
      final report = _feed([
        'Resolving dependencies...',
        '[1,2,3]',
        _start(1, 'adds'),
        _done(1),
        '',
      ]);

      expect(report.rawOutput, ['Resolving dependencies...', '[1,2,3]']);
      expect(report.passed, 1);
    });

    test('reads success from the done event', () {
      expect(
          _feed([
            jsonEncode({'success': true, 'type': 'done'})
          ]).success,
          isTrue);
      expect(
          _feed([
            jsonEncode({'success': false, 'type': 'done'})
          ]).success,
          isFalse);
      expect(_feed([]).success, isFalse);
    });
  });

  group('stacked test output -', () {
    FlutterTestReport failing() => _feed([
          _start(1, 'adds'),
          _done(1),
          _start(2, 'shows the dialog'),
          _error(2, 'did not reach its until condition', 'trace here'),
          _done(2, result: 'failure'),
          _print(2, 'a print'),
          jsonEncode({'success': false, 'type': 'done'}),
        ])
          ..duration = const Duration(milliseconds: 2810);

    test('text has a summary and one FAILED block per failure', () {
      final text = formatTestReport(failing());

      expect(text,
          startsWith('stacked test: 1 passed, 1 failed, 0 skipped (2.8s)'));
      expect(text, contains('FAILED: shows the dialog\ndid not reach'));
      expect(text, isNot(contains('trace here')));
      expect(text, isNot(contains('a print')));
    });

    test('verbose text adds stack traces and prints', () {
      final text = formatTestReport(failing(), verbose: true);

      expect(text, contains('trace here'));
      expect(text, contains('a print'));
    });

    test('text for a compile error shows the raw output', () {
      final report = _feed([
        'lib/main.dart:1:1: Error: nope',
        _start(1, 'loading test/a_test.dart'),
        _error(1, 'Failed to load', 'trace'),
        _done(1, result: 'error', hidden: true),
        jsonEncode({'success': false, 'type': 'done'}),
      ]);

      final text = formatTestReport(report);

      expect(text, contains('flutter test failed before running any tests:'));
      expect(text, contains('lib/main.dart:1:1: Error: nope'));
      expect(text, contains('Failed to load'));
      expect(text, isNot(contains('FAILED:')));
    });

    test('json has the documented keys, with stackTrace only when verbose', () {
      final json = testReportJson(failing());

      expect(json.keys.toList(),
          ['passed', 'failed', 'skipped', 'durationMs', 'success', 'failures']);
      expect(json['durationMs'], 2810);
      expect((json['failures'] as List).single, {
        'name': 'shows the dialog',
        'message': 'did not reach its until condition'
      });

      final verbose = testReportJson(failing(), verbose: true);
      expect((verbose['failures'] as List).single['stackTrace'], 'trace here');
    });

    test('json output holds raw lines only when everything failed', () {
      final report = _feed([
        'compile output',
        _start(1, 'loading x'),
        _error(1, 'boom', 'trace'),
        _done(1, result: 'error', hidden: true),
      ]);

      expect(testReportJson(report)['output'], ['compile output']);
      expect(testReportJson(failing()).containsKey('output'), isFalse);
    });

    test('exit code is 0 only when the run succeeded with no failures', () {
      final passing = _feed([
        _start(1, 'adds'),
        _done(1),
        jsonEncode({'success': true, 'type': 'done'}),
      ]);

      expect(testExitCode(passing), 0);
      expect(testExitCode(failing()), 1);
      expect(testExitCode(FlutterTestReport()), 1);
    });
  });
}
