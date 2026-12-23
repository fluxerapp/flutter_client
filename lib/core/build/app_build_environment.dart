enum AppBuildEnvironment {
  canary,
  beta,
  stable;

  // ignore: do_not_use_environment -- isolate the local Linux build from Canary
  static const bool localLinux = bool.fromEnvironment('OXYGEN_LOCAL_LINUX');

  String get desktopDisplayName => switch (this) {
    AppBuildEnvironment.canary when localLinux => 'Fluxer Oxygen Local',
    AppBuildEnvironment.stable => 'Fluxer Oxygen',
    AppBuildEnvironment.beta => 'Fluxer Oxygen Beta',
    AppBuildEnvironment.canary => 'Fluxer Oxygen Canary',
  };
}
