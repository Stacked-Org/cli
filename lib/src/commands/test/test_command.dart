import 'dart:convert';
import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:stacked_cli/src/locator.dart';
import 'package:stacked_cli/src/services/flutter_test_service.dart';

const String ksJson = 'json';
const String ksVerbose = 'verbose';
const String ksPlainName = 'plain-name';
const String kDefaultJourneyPath = 'test/behavior';

class TestCommand extends Command {
  final _flutterTestService = locator<FlutterTestService>();

  @override
  String get description =>
      'Runs journey tests in test/behavior (or the paths given) and prints failures in a form agents can act on.';

  @override
  String get name => 'test';

  @override
  String get invocation => 'stacked test [options] [test paths]';

  TestCommand() {
    argParser
      ..addFlag(
        ksJson,
        negatable: false,
        help: 'Print the report as one JSON object.',
      )
      ..addFlag(
        ksVerbose,
        negatable: false,
        help: 'Include stack traces and print output.',
      )
      ..addOption(
        ksPlainName,
        help: 'Passed through to flutter test.',
        valueHelp: 'name',
      );
  }

  @override
  Future<void> run() async {
    if (!File('pubspec.yaml').existsSync()) {
      stdout.writeln('Run stacked test from the root of a Flutter project.');
      exit(64);
    }

    final paths = List<String>.from(argResults!.rest);
    if (paths.isEmpty) {
      if (!Directory(kDefaultJourneyPath).existsSync()) {
        stdout.writeln(
          'No test/behavior folder. Create journeys there, or pass test paths: stacked test test/my_test.dart',
        );
        exit(64);
      }
      paths.add(kDefaultJourneyPath);
    }

    final plainName = argResults![ksPlainName] as String?;
    final report = await _flutterTestService.run([
      ...paths,
      if (plainName != null) ...['--plain-name', plainName],
    ]);

    final verbose = argResults![ksVerbose] as bool;
    if (argResults![ksJson] as bool) {
      stdout.writeln(jsonEncode(testReportJson(report, verbose: verbose)));
    } else {
      stdout.writeln(formatTestReport(report, verbose: verbose));
    }

    exit(testExitCode(report));
  }
}

/// 0 when the run succeeded and nothing failed, otherwise 1.
int testExitCode(FlutterTestReport report) =>
    report.success && report.failed == 0 ? 0 : 1;

String _lastLines(List<String> lines, int count) =>
    lines.sublist(lines.length > count ? lines.length - count : 0).join('\n');

/// The JSON object printed by `stacked test --json`.
Map<String, Object?> testReportJson(
  FlutterTestReport report, {
  bool verbose = false,
}) {
  final raw = report.rawOutput;
  return <String, Object?>{
    'passed': report.passed,
    'failed': report.failed,
    'skipped': report.skipped,
    'durationMs': report.duration.inMilliseconds,
    'success': report.success,
    'failures': [
      for (final failure in report.failures)
        <String, Object?>{
          'name': failure.name,
          'message': failure.message,
          if (verbose) 'stackTrace': failure.stackTrace,
        },
    ],
    if (report.failed > 0 && report.passed == 0)
      'output': raw.sublist(raw.length > 60 ? raw.length - 60 : 0),
  };
}

/// The text printed by `stacked test`.
String formatTestReport(FlutterTestReport report, {bool verbose = false}) {
  final seconds = (report.duration.inMilliseconds / 1000).toStringAsFixed(1);
  final buffer = StringBuffer(
    'stacked test: ${report.passed} passed, ${report.failed} failed, ${report.skipped} skipped (${seconds}s)\n',
  );

  final failedBeforeRunning = !report.success && !report.ranAnyTests;
  if (failedBeforeRunning) {
    buffer
      ..writeln()
      ..writeln('flutter test failed before running any tests:');
    final lines = <String>[
      ..._lastLines(report.rawOutput, 60).split('\n'),
      ...report.failures.map((f) => f.message),
    ].where((l) => l.isNotEmpty);
    for (final line in lines) {
      buffer.writeln(line);
    }
  } else {
    for (final failure in report.failures) {
      buffer
        ..writeln()
        ..writeln('FAILED: ${failure.name}')
        ..writeln(failure.message);
      if (verbose && failure.stackTrace != null) {
        buffer
          ..writeln()
          ..writeln(failure.stackTrace);
      }
    }
  }

  if (verbose && report.prints.isNotEmpty) {
    buffer
      ..writeln()
      ..writeln('Print output:');
    report.prints.forEach(buffer.writeln);
  }

  return buffer.toString().trimRight();
}
