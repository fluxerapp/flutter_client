import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';

abstract interface class SessionHooks {
  bool get suspendsInactive;

  void started(AccountSessionsController controller, AccountSession session);

  void leaving(AccountSession previous, AccountSession next);

  void entered(AccountSession session);

  void useInstance(AccountSession session, InstanceConfigSnapshot instance);

  void openPath(AccountSession session, String path);

  void deviceSettingsChanged(AccountSession session);

  bool holdsCall(AccountSession session);

  Future<void> leaveCall(AccountSession session);

  Future<void> whenLoaded(AccountSession session);

  Future<void> flush(AccountSession session);

  Future<void> trim(AccountSession session);
}
