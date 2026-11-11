import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:path/path.dart' as p;
import 'package:stacked_cli/src/locator.dart';
import 'package:stacked_cli/src/services/config_service.dart';
import 'package:stacked_cli/src/services/pubspec_service.dart';
import 'package:stacked_cli/src/services/template_service.dart';
import 'package:stacked_cli/src/templates/compiled_template_map.dart';
import 'package:stacked_cli/src/templates/template_constants.dart';

const String ksForce = 'force';
const String ksHarness = 'harness';

/// Files written by `stacked skills`, as template output paths.
const List<String> kSkillsTemplatePaths = [
  '.claude/skills/stacked/SKILL.md.stk',
  '.claude/skills/stacked/existing-app.md.stk',
  'AGENTS.md.stk',
  'CLAUDE.md.stk',
];

/// Extra files written by `stacked skills --harness`.
const List<String> kHarnessTemplatePaths = [
  'test/harness.dart.stk',
  'test/fixtures/fixtures.dart.stk',
];

/// The template folder that has the docs and harness for a project.
const String kMobileTemplateType = 'mobile';
const String kWebTemplateType = 'web';

/// The line printed at the end of `stacked skills --harness`.
const String kHarnessNextStep =
    'Next: follow .claude/skills/stacked/existing-app.md to match test/harness.dart to this app and fake its services.';

const String kBehaviorGitkeepPath = 'test/behavior/.gitkeep';

/// Whether the generated locator [source] belongs to an app that uses router v2
/// (Navigator 2.0): its `setupLocator` takes a `stackedRouter` parameter.
bool isRouterV2Locator(String source) {
  final setup =
      RegExp(r'setupLocator\s*\(([^)]*)\)', dotAll: true).firstMatch(source);
  return setup != null && setup.group(1)!.contains('stackedRouter');
}

/// The template type whose harness fits the app whose generated locator file
/// content is [locatorSource], which is null when there is none.
String harnessTemplateTypeFor(String? locatorSource) =>
    locatorSource != null && isRouterV2Locator(locatorSource)
        ? kWebTemplateType
        : kMobileTemplateType;

class SkillsCommand extends Command {
  final _configService = locator<ConfigService>();
  final _pubspecService = locator<PubspecService>();
  final _templateService = locator<TemplateService>();

  @override
  String get description =>
      'Adds agent skills and context for building and testing with Stacked to this project.';

  @override
  String get name => 'skills';

  SkillsCommand() {
    argParser
      ..addFlag(
        ksForce,
        negatable: false,
        help: 'Overwrite existing files.',
      )
      ..addFlag(
        ksHarness,
        negatable: false,
        help:
            'Also write test/harness.dart, test/fixtures/fixtures.dart and test/behavior/.gitkeep when they are missing.',
      );
  }

  @override
  Future<void> run() async {
    if (!File('pubspec.yaml').existsSync()) {
      stdout.writeln('Run stacked skills from the root of a Flutter project.');
      exit(64);
    }

    await _configService.composeAndLoadConfigFile();
    await _pubspecService.initialise();
    final packageName = _pubspecService.getPackageName;

    final force = argResults![ksForce] as bool;
    final templates = kCompiledStackedTemplates[kTemplateNameApp]!;

    String contentOf(String templatePath, {String type = kMobileTemplateType}) {
      final file = templates[type]!.templateFiles.firstWhere(
            (f) => f.relativeOutputPath == templatePath,
          );
      return _templateService.renderContentForTemplate(
        content: file.content,
        templateName: kTemplateNameApp,
        name: packageName,
      );
    }

    for (final templatePath in kSkillsTemplatePaths) {
      _write(
        _outputPath(templatePath),
        contentOf(templatePath),
        overwrite: force,
      );
    }

    if (argResults![ksHarness] as bool) {
      // Harness files hold user code, so they are only written when missing.
      final type = harnessTemplateTypeFor(_readLocatorSource());
      for (final templatePath in kHarnessTemplatePaths) {
        _write(
          _outputPath(templatePath),
          contentOf(templatePath, type: type),
          overwrite: false,
        );
      }
      _write(kBehaviorGitkeepPath, '', overwrite: false);
      stdout.writeln(kHarnessNextStep);
    }
  }

  /// The generated locator file of this project, or null when it is missing.
  String? _readLocatorSource() {
    final appPath = _configService.stackedAppFilePath;
    final locatorPath = p.join(
      'lib',
      appPath.replaceFirst(RegExp(r'\.dart$'), '.locator.dart'),
    );
    final file = File(locatorPath);
    return file.existsSync() ? file.readAsStringSync() : null;
  }

  String _outputPath(String templatePath) =>
      templatePath.replaceFirst(RegExp(r'\.stk$'), '');

  void _write(String relativePath, String content, {required bool overwrite}) {
    final file = File(relativePath);
    if (file.existsSync() && !overwrite) {
      stdout.writeln('exists, skipped: $relativePath');
      return;
    }

    file.parent.createSync(recursive: true);
    file.writeAsStringSync(content);
    stdout.writeln('wrote $relativePath');
  }
}
