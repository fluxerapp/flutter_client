enum AppBuildEnvironment {
  canary,
  beta,
  stable;

  String get desktopDisplayName => switch (this) {
    AppBuildEnvironment.stable => 'Fluxer Oxygen',
    AppBuildEnvironment.beta => 'Fluxer Oxygen Beta',
    AppBuildEnvironment.canary => 'Fluxer Oxygen Canary',
  };
}
