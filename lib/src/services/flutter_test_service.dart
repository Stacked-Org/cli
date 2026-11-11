import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// A single failed test, as reported by `flutter test --reporter json`.
class FlutterTestFailure {
  final String name;
  final String message;
  final String? stackTrace;

  const FlutterTestFailure({
    required this.name,
    required this.message,
    this.stackTrace,
  });
}

const String _genericFailureHint = 'See exception logs above';

final RegExp _thrownException = RegExp(
  r'was thrown running a test:\n(.*?)\n\nWhen the exception was thrown',
  dotAll: true,
);

/// Accumulates the events of `flutter test --reporter json` into counts,
/// failures and output that commands can print.
class FlutterTestReport {
  int passed = 0, failed = 0, skipped = 0;

  /// Number of failures that came from a hidden `loading <file>` pseudo-test,
  /// which is how compile errors show up. A subset of [failed].
  int loadFailures = 0;
  final List<FlutterTestFailure> failures = [];

  /// Every print event's message, in order.
  final List<String> prints = [];

  /// Stdout lines that weren't JSON, plus all stderr lines.
  final List<String> rawOutput = [];

  /// From the final `{"type":"done","success":...}` event.
  bool success = false;
  int exitCode = 0;
  Duration duration = Duration.zero;

  final Map<int, String> _names = {};
  final Map<int, bool> _skipMetadata = {};
  final Map<int, List<String>> _errors = {};
  final Map<int, List<String>> _stackTraces = {};
  final Map<int, List<String>> _testPrints = {};

  /// True when at least one test that isn't a loading pseudo-test was counted.
  bool get ranAnyTests => passed + skipped + (failed - loadFailures) > 0;

  /// Feed one stdout line from `flutter test --reporter json`.
  void addLine(String line) {
    if (line.trim().isEmpty) return;

    Object? decoded;
    try {
      decoded = jsonDecode(line);
    } on FormatException {
      rawOutput.add(line);
      return;
    }

    if (decoded is! Map) {
      rawOutput.add(line);
      return;
    }

    final event = decoded;
    switch (event['type']) {
      case 'testStart':
        final test = event['test'];
        if (test is! Map) return;
        final id = test['id'];
        if (id is! int) return;
        _names[id] = '${test['name']}';
        final metadata = test['metadata'];
        _skipMetadata[id] = metadata is Map && metadata['skip'] == true;
        break;
      case 'error':
        final id = event['testID'];
        if (id is! int) return;
        _errors.putIfAbsent(id, () => <String>[]).add('${event['error']}');
        final stackTrace = event['stackTrace'];
        if (stackTrace != null) {
          _stackTraces
              .putIfAbsent(id, () => <String>[])
              .add(stackTrace.toString());
        }
        break;
      case 'print':
        final message = event['message'];
        if (message != null) {
          prints.add(message.toString());
          final id = event['testID'];
          if (id is int) {
            _testPrints.putIfAbsent(id, () => <String>[]).add('$message');
          }
        }
        break;
      case 'testDone':
        _handleTestDone(event);
        break;
      case 'done':
        success = event['success'] == true;
        break;
      default:
        break;
    }
  }

  void _handleTestDone(Map event) {
    final id = event['testID'];
    if (id is! int) return;

    final name = _names[id] ?? 'test $id';
    final errors = _errors[id] ?? const <String>[];
    final stackTraces = _stackTraces[id] ?? const <String>[];
    final hidden = event['hidden'] == true;

    if (hidden && errors.isEmpty) return;

    if (hidden) {
      loadFailures++;
      _addFailure(id, name, errors, stackTraces);
      return;
    }

    if (event['skipped'] == true || (_skipMetadata[id] ?? false)) {
      skipped++;
      return;
    }

    if (event['result'] == 'success') {
      passed++;
      return;
    }

    _addFailure(id, name, errors, stackTraces);
  }

  /// `testWidgets` reports the real exception through a print event and ends
  /// with a generic error event. When that happens, the printed exception text
  /// is the message an agent can act on.
  String _messageFor(int id, List<String> errors) {
    final generic = errors.any((e) => e.contains(_genericFailureHint));
    if (generic) {
      for (final text in _testPrints[id] ?? const <String>[]) {
        final match = _thrownException.firstMatch(text);
        if (match != null) return match.group(1)!.trim();
      }
    }
    return errors.join('\n\n');
  }

  void _addFailure(
    int id,
    String name,
    List<String> errors,
    List<String> stackTraces,
  ) {
    failed++;
    failures.add(FlutterTestFailure(
      name: name,
      message: _messageFor(id, errors),
      stackTrace: stackTraces.isEmpty ? null : stackTraces.first,
    ));
  }
}

/// Runs `flutter test` with the JSON reporter and collects a report.
class FlutterTestService {
  /// Runs `flutter test <args> --reporter json` in [workingDirectory] and
  /// returns the report.
  Future<FlutterTestReport> run(
    List<String> args, {
    String? workingDirectory,
  }) async {
    final report = FlutterTestReport();
    final stopwatch = Stopwatch()..start();

    try {
      final process = await Process.start(
        'flutter',
        ['test', ...args, '--reporter', 'json'],
        workingDirectory: workingDirectory,
        // Only Windows needs a shell to find flutter.bat. Elsewhere a shell
        // would split arguments that contain spaces, like --plain-name values.
        runInShell: Platform.isWindows,
      );

      final stdoutDone = process.stdout
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .forEach(report.addLine);
      final stderrDone = process.stderr
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .forEach(report.rawOutput.add);

      await Future.wait([stdoutDone, stderrDone]);
      report.exitCode = await process.exitCode;
    } on ProcessException catch (e) {
      report.rawOutput.add('Could not run flutter: ${e.message}');
      report.exitCode = 127;
    }

    stopwatch.stop();
    report.duration = stopwatch.elapsed;
    return report;
  }
}
