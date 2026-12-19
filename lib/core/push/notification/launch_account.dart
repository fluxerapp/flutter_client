import 'package:fluxer_app/core/database/device/daos/account_dao.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:fluxer_app/features/auth/domain/auth_session.dart';

Future<bool> selectStoredAccountForLaunchPayload({
  required String? payloadJson,
  required AccountDao dao,
  required Future<AuthSession?> Function(String userId) readSession,
}) async {
  final String? targetUserId = targetUserIdFromPushPayloadJson(payloadJson);
  if (targetUserId == null) {
    return false;
  }
  final row = await dao.getAccount(targetUserId);
  if (row == null || !row.isValid) {
    return false;
  }
  final AuthSession? session = await readSession(targetUserId);
  if (session == null) {
    return false;
  }
  await dao.setActiveUserId(targetUserId);
  return true;
}
