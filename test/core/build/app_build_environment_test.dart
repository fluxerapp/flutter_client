import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';

void main() {
  group('AppBuildEnvironment', () {
    test('each channel has its own display name', () {
      final Set<String> names = AppBuildEnvironment.values
          .map(
            (AppBuildEnvironment environment) => environment.desktopDisplayName,
          )
          .toSet();
      expect(
        names,
        hasLength(AppBuildEnvironment.values.length),
        reason: 'side by side channels must be told apart in the shell',
      );
    });

    test('names each channel like its macOS bundle', () {
      expect(
        <String>[
          for (final AppBuildEnvironment environment in <AppBuildEnvironment>[
            AppBuildEnvironment.stable,
            AppBuildEnvironment.beta,
            AppBuildEnvironment.canary,
          ])
            environment.desktopDisplayName,
        ],
        <String>['Fluxer Oxygen', 'Fluxer Oxygen Beta', 'Fluxer Oxygen Canary'],
        reason:
            'the windows notifications, linux autostart entry and plasma '
            'notification hint show these names',
      );
    });
  });
}
