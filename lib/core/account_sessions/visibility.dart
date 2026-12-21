import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

enum SessionVisibility { active, warm, suspended }

class SessionVisibilityNotifier extends Notifier<SessionVisibility> {
  SessionVisibilityNotifier([this._initial = SessionVisibility.active]);

  final SessionVisibility _initial;

  @override
  SessionVisibility build() => _initial;

  void show(SessionVisibility visibility) {
    if (state != visibility) {
      state = visibility;
    }
  }
}

final NotifierProvider<SessionVisibilityNotifier, SessionVisibility>
sessionVisibilityProvider =
    NotifierProvider<SessionVisibilityNotifier, SessionVisibility>(
      SessionVisibilityNotifier.new,
    );

bool isActiveSession(Ref ref) =>
    ref.read(sessionVisibilityProvider) == SessionVisibility.active;

void pauseWhileInactive(
  Ref ref,
  List<StreamSubscription<Object?>?> Function() subscriptions,
) {
  ref.listen<SessionVisibility>(sessionVisibilityProvider, (
    SessionVisibility? previous,
    SessionVisibility next,
  ) {
    final bool wasActive = previous == SessionVisibility.active;
    final bool isActive = next == SessionVisibility.active;
    for (final StreamSubscription<Object?> subscription
        in subscriptions().nonNulls) {
      if (wasActive && !isActive) {
        subscription.pause();
      } else if (isActive && subscription.isPaused) {
        subscription.resume();
      }
    }
  });
}

void whileActive(Ref ref, void Function() Function() attach) {
  void Function()? detach;
  void release() {
    final void Function()? current = detach;
    detach = null;
    current?.call();
  }

  ref
    ..listen<SessionVisibility>(sessionVisibilityProvider, (
      _,
      SessionVisibility next,
    ) {
      if (next == SessionVisibility.active) {
        detach ??= attach();
      } else {
        release();
      }
    }, fireImmediately: true)
    ..onDispose(release);
}

void applyWhenActive(Ref ref, void Function() apply) => whileActive(ref, () {
  apply();
  return () {};
});

void applyEachActivation(Ref ref, void Function() apply) {
  ref.listen<SessionVisibility>(sessionVisibilityProvider, (
    _,
    SessionVisibility next,
  ) {
    if (next == SessionVisibility.active) {
      apply();
    }
  });
}
