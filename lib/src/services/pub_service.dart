import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:pub_semver/pub_semver.dart';
import 'package:pub_updater/pub_updater.dart';
import 'package:stacked_cli/src/constants/command_constants.dart';
import 'package:stacked_cli/src/constants/config_constants.dart';
import 'package:stacked_cli/src/locator.dart';

import 'process_service.dart';

/// Provides functionality to interact with pacakges
///
/// A stable install follows stable releases. A prerelease install (a beta)
/// follows the newest published version of any kind, so it moves to newer
/// betas and then to the stable release that follows them.
class PubService {
  PubService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  final _processService = locator<ProcessService>();

  final _pubUpdater = PubUpdater();

  /// Returns current `stacked_cli` version installed on the system.
  Future<String> getCurrentVersion() async {
    String version = currentVersionNotAvailable;

    final packages = await _processService.runPubGlobalList();
    for (var package in packages) {
      if (!package.contains(ksStackedCli)) continue;
      final splitResults = package.split(' ');
      if (splitResults.length > 2) {
        version = splitResults[1];
      } else {
        version = splitResults.last;
      }
      break;
    }

    return version;
  }

  /// Returns the latest published version of `stacked_cli` for the installed
  /// channel: the latest stable release for a stable install, and the newest
  /// release of any kind for a prerelease install.
  Future<String> getLatestVersion() async {
    if (isPrerelease(await getCurrentVersion())) {
      return newestVersion(await _publishedVersions());
    }
    return await _pubUpdater.getLatestVersion(ksStackedCli);
  }

  /// Checks whether or not has the latest version for `stacked_cli` package
  /// installed on the system.
  Future<bool> hasLatestVersion() async {
    final currentVersion = await getCurrentVersion();
    if (currentVersion == currentVersionNotAvailable) {
      await update();
      return true;
    }

    if (isPrerelease(currentVersion)) {
      try {
        final latest = newestVersion(await _publishedVersions());
        return Version.parse(latest) <= Version.parse(currentVersion);
      } catch (_) {
        // Never block a command because pub.dev couldn't be reached.
        return true;
      }
    }

    return await _pubUpdater.isUpToDate(
      packageName: ksStackedCli,
      currentVersion: currentVersion,
    );
  }

  /// Returns the version `stacked update` should activate. Null means pub's
  /// default, the latest stable release, which is right for a stable install.
  Future<String?> getUpdateVersion() async {
    if (!isPrerelease(await getCurrentVersion())) return null;
    return newestVersion(await _publishedVersions());
  }

  /// Updates `stacked_cli` package on the system.
  Future<ProcessResult> update() async {
    return await _pubUpdater.update(packageName: ksStackedCli);
  }

  /// Every version of `stacked_cli` on pub.dev, retracted ones left out.
  Future<List<String>> _publishedVersions() async {
    final response = await _client.get(
      Uri.parse('https://pub.dev/api/packages/$ksStackedCli'),
      headers: {'Accept': 'application/vnd.pub.v2+json'},
    );
    if (response.statusCode != 200) {
      throw HttpException(
        'pub.dev returned ${response.statusCode} for $ksStackedCli',
      );
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return [
      for (final entry in body['versions'] as List)
        if (entry is Map && entry['retracted'] != true)
          entry['version'] as String,
    ];
  }

  /// Whether [version] is a valid prerelease version, such as `2.0.0-beta.1`.
  static bool isPrerelease(String version) {
    try {
      return Version.parse(version).isPreRelease;
    } on FormatException {
      return false;
    }
  }

  /// The highest of [versions], prereleases included. Versions that can't be
  /// parsed are ignored. Throws a [StateError] when none can be parsed.
  static String newestVersion(Iterable<String> versions) {
    Version? newest;
    for (final text in versions) {
      final Version version;
      try {
        version = Version.parse(text);
      } on FormatException {
        continue;
      }
      if (newest == null || version > newest) newest = version;
    }
    if (newest == null) throw StateError('No valid versions in $versions');
    return newest.toString();
  }
}
