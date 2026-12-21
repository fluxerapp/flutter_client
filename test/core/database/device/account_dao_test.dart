import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';

import '../../../helpers/open_test_device_database.dart';

void main() {
  test('a badge saved after signing out leaves nothing behind', () async {
    final DeviceDatabase device = openTestDeviceDatabase();
    await device.accountDao.saveTestAccount(userId: 'a');
    await device.accountDao.saveTestAccount(userId: 'b');
    Future<void> save(String userId, int mentions) => device.accountDao
        .saveSummary(userId: userId, mentionCount: mentions, hasUnread: true);
    await save('a', 1);
    await save('b', 2);
    await save('b', 3);

    await device.forgetAccount('a');
    await save('a', 4);

    final Map<String, AccountSummaryRow> summaries = await device.accountDao
        .watchSummaries()
        .first;
    expect(summaries.keys, <String>['b']);
    expect(summaries['b']!.mentionCount, 3);
  });
}
