import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/linux/linux_desktop_integration.dart';

typedef _Channel = ({String id, String name});

void main() {
  final Directory root = _findProjectRoot(Directory.current);
  final String cmake = File(
    '${root.path}/linux/CMakeLists.txt',
  ).readAsStringSync();
  final String defaultEnvironment = RegExp(
    r'^set\(APP_ENVIRONMENT "([^"]*)"\)$',
    multiLine: true,
  ).firstMatch(cmake)!.group(1)!;
  // Keyed by the STREQUAL value, null for the else() branch.
  final Map<String?, _Channel> branches = <String?, _Channel>{
    for (final RegExpMatch match in RegExp(
      r'^(?:(?:if|elseif)\(APP_ENVIRONMENT STREQUAL "([^"]*)"\)|else\(\))\n'
      r'\s*set\(APPLICATION_ID "([^"]*)"\)\n'
      r'\s*set\(APPLICATION_NAME "([^"]*)"\)$',
      multiLine: true,
    ).allMatches(cmake))
      match.group(1): (id: match.group(2)!, name: match.group(3)!),
  };
  _Channel cmakeChannel(String environment) =>
      branches[environment] ?? branches[null]!;

  group('linux/CMakeLists.txt', () {
    for (final AppBuildEnvironment environment in AppBuildEnvironment.values) {
      test('gives ${environment.name} the application id Dart uses', () {
        expect(
          cmakeChannel(environment.name).id,
          linuxApplicationIdFor(environment),
          reason:
              'the launcher entry, autostart entry and notifications name '
              'the id the runner registers',
        );
      });

      test('gives ${environment.name} the display name Dart uses', () {
        expect(
          cmakeChannel(environment.name).name,
          environment.desktopDisplayName,
          reason: 'the launcher and autostart entries show the same name',
        );
      });
    }

    test('gives a build without a define the application id Dart uses', () {
      expect(
        cmakeChannel(defaultEnvironment).id,
        linuxApplicationId(),
        reason: 'both default APP_ENVIRONMENT when no define is passed',
      );
    });

    test('gives a build without a define the display name Dart uses', () {
      expect(
        cmakeChannel(defaultEnvironment).name,
        AppBuildConfig.environment.desktopDisplayName,
        reason: 'both default APP_ENVIRONMENT when no define is passed',
      );
    });
  });
}

Directory _findProjectRoot(Directory start) {
  Directory? current = start;
  while (current != null) {
    if (File('${current.path}/pubspec.yaml').existsSync()) {
      return current;
    }
    current = current.parent;
  }
  throw StateError('Could not find project root (pubspec.yaml)');
}
