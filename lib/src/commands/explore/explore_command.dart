import 'dart:convert';
import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:stacked_cli/src/commands/explore/explore_compact.dart';
import 'package:stacked_cli/src/commands/explore/explore_steps.dart';
import 'package:stacked_cli/src/locator.dart';
import 'package:stacked_cli/src/services/flutter_test_service.dart';

const String ksFixtures = 'fixtures';
const String ksKeep = 'keep';
const String ksCompact = 'compact';

const String kExploreTestFolder = 'test/.stacked';
const String kExploreTestFile = 'test/.stacked/explore_test.dart';
const String kExplorePrefix = 'STACKED_EXPLORE ';

class ExploreCommand extends Command {
  final _flutterTestService = locator<FlutterTestService>();

  @override
  String get description =>
      'Boots the app under flutter test, runs the given steps and prints the focused screen as JSON after each one.';

  @override
  String get name => 'explore';

  @override
  String get invocation =>
      'stacked explore [--fixtures <Dart expression>] [--keep] [--compact] -- <steps...>';

  ExploreCommand() {
    argParser
      ..addOption(
        ksFixtures,
        help:
            'A Dart expression for the fixture set, such as Fixtures.signedOut.',
        valueHelp: 'Fixtures.signedOut',
      )
      ..addFlag(
        ksKeep,
        negatable: false,
        help: 'Keep the generated test file.',
      )
      ..addFlag(
        ksCompact,
        negatable: false,
        help:
            'Print actions as one-line signatures and drop empty keys, to save tokens.',
      );
  }

  @override
  Future<void> run() async {
    if (!File('test/harness.dart').existsSync()) {
      stdout.writeln(
        'stacked explore needs test/harness.dart. Create the app with the latest template or run: stacked skills --harness',
      );
      exit(64);
    }

    final List<ExploreToken> steps;
    try {
      steps = parseExploreSteps(argResults!.rest);
    } on FormatException catch (e) {
      stdout.writeln(jsonEncode({
        'done': true,
        'ok': false,
        'error': {'code': 'invalid_steps', 'message': e.message},
      }));
      exit(64);
    }

    final file = File(kExploreTestFile);
    file.parent.createSync(recursive: true);
    file.writeAsStringSync(
      exploreTestSource(steps, fixtures: argResults![ksFixtures] as String?),
    );

    var exitCode = 1;
    try {
      final compact = argResults![ksCompact] as bool;
      final report = await _flutterTestService.run([kExploreTestFile]);

      String? lastLine;
      for (final print in report.prints) {
        if (!print.startsWith(kExplorePrefix)) continue;
        lastLine = print.substring(kExplorePrefix.length);
        stdout.writeln(compact ? _compactLine(lastLine) : lastLine);
      }

      if (lastLine == null) {
        stdout.writeln(jsonEncode({
          'done': true,
          'ok': false,
          'error': {'code': 'run_failed', 'message': runFailedMessage(report)},
        }));
      } else {
        exitCode = exploreExitCode(lastLine);
      }
    } finally {
      _cleanUp(file, keep: argResults![ksKeep] as bool);
    }

    exit(exitCode);
  }

  /// Compacts [line] when it is a JSON object, otherwise returns it unchanged.
  String _compactLine(String line) {
    try {
      final decoded = jsonDecode(line);
      if (decoded is Map<String, dynamic>) {
        return jsonEncode(compactExploreLine(decoded));
      }
    } on FormatException {
      // Not JSON, print as-is.
    }
    return line;
  }

  void _cleanUp(File file, {required bool keep}) {
    if (keep) return;
    if (file.existsSync()) file.deleteSync();
    final folder = Directory(kExploreTestFolder);
    if (folder.existsSync() && folder.listSync().isEmpty) folder.deleteSync();
  }
}

/// The last 40 lines of raw output plus the failure messages, joined with
/// newlines.
String runFailedMessage(FlutterTestReport report) {
  final raw = report.rawOutput;
  final lines = <String>[
    ...raw.sublist(raw.length > 40 ? raw.length - 40 : 0),
    ...report.failures.map((f) => f.message),
  ];
  return lines.join('\n');
}

/// 0 when [lastLine] is JSON with `done == true && ok == true`, otherwise 1.
int exploreExitCode(String? lastLine) {
  if (lastLine == null) return 1;
  try {
    final decoded = jsonDecode(lastLine);
    if (decoded is Map && decoded['done'] == true && decoded['ok'] == true) {
      return 0;
    }
  } on FormatException {
    // Not JSON, so not a successful done line.
  }
  return 1;
}
