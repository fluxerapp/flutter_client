import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart'
    show QueryExecutor, QueryRow, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/account_files.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/database/split_migration.dart';
import 'package:fluxer_app/core/instance/account_instance_key.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:sqlite3/sqlite3.dart';

QueryExecutor _open(File file) => NativeDatabase(file);

const String _otherInstance =
    '{"api_base_url":"https://api.example.org","gateway_url":"",'
    '"display_domain":"example.org"}';

void main() {
  late Directory root;
  late DatabaseFiles files;

  setUp(() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    root = Directory.systemTemp.createTempSync('fluxer_split_');
    files = DatabaseFiles(root);
  });

  tearDown(() => root.deleteSync(recursive: true));

  Future<void> createLegacy({
    List<String> settingsOwners = const <String>['user-a'],
  }) async {
    final FluxerDatabase content = FluxerDatabase.beforeSplit(
      _open(files.legacy),
    );
    await content.customSelect('SELECT 1').get();
    for (final String statement in <String>[
      '''CREATE TABLE auth_sessions (user_id TEXT NOT NULL PRIMARY KEY, username TEXT, global_name TEXT, discriminator TEXT, avatar TEXT, email TEXT, is_valid INTEGER NOT NULL DEFAULT 1, instance_snapshot_json TEXT, last_active INTEGER NOT NULL, created_at INTEGER NOT NULL)''',
      '''CREATE TABLE mobile_push_registrations (user_id TEXT NOT NULL PRIMARY KEY, push_subscription_id TEXT NOT NULL, endpoint_url TEXT NOT NULL, encryption_key TEXT NOT NULL, auth_secret TEXT NOT NULL, vapid_public_key TEXT)''',
      '''CREATE TABLE recent_instances (domain TEXT NOT NULL PRIMARY KEY, name TEXT, url TEXT, last_used INTEGER NOT NULL)''',
      '''CREATE TABLE local_settings (scope TEXT NOT NULL, key TEXT NOT NULL, value TEXT NOT NULL, updated_at INTEGER NOT NULL, PRIMARY KEY (scope, key))''',
      '''INSERT INTO auth_sessions VALUES ('user-a', 'ada', 'Ada', '0001', 'hash', 'ada@example.com', 1, NULL, 200, 10)''',
      '''INSERT INTO auth_sessions VALUES ('user-b', 'ben', NULL, '0002', NULL, NULL, 1, '$_otherInstance', 100, 20)''',
      '''INSERT INTO auth_sessions VALUES ('user-c', 'cy', NULL, '0003', NULL, NULL, 0, NULL, 300, 30)''',
      '''INSERT INTO mobile_push_registrations VALUES ('user-a', 'sub', 'https://push.example.com', 'enc', 'auth', 'key')''',
      '''INSERT INTO mobile_push_registrations VALUES ('__unified_push_vapid__:example.org', '', '', '', '', 'vapid')''',
      "INSERT INTO recent_instances VALUES ('example.org', 'Example', NULL, 5)",
      "INSERT INTO local_settings VALUES ('device', 'theme', '1', 5)",
      "INSERT INTO composer_drafts (channel_id, content) VALUES ('1', 'draft')",
      '''INSERT INTO user_preferences (user_id, emoji_skin_tone) VALUES ('user-a', 'a-tone'), ('user-b', 'b-tone')''',
      for (final String owner in settingsOwners)
        '''INSERT INTO user_settings_table (user_id, data) VALUES ('$owner', '{}')''',
    ]) {
      await content.customStatement(statement);
    }
    await content.close();
  }

  Future<DeviceDatabase> openDevice() async {
    final DeviceDatabase device = DeviceDatabase.using(_open(files.device));
    addTearDown(device.close);
    return device;
  }

  Future<FluxerDatabase> openAccount(
    String userId,
    DeviceDatabase device,
  ) async {
    files.account(userId).parent.createSync(recursive: true);
    final FluxerDatabase account = FluxerDatabase.forTesting(
      _open(files.account(userId)),
      ownerUserId: userId,
      takeStagedPreferences: stagedPreferencesTaker(device, userId),
    );
    addTearDown(account.close);
    return account;
  }

  Future<void> expectSplit() async {
    expect(files.legacy.existsSync(), isFalse);
    final DeviceDatabase device = await openDevice();
    expect(await device.accountDao.getActiveUserId(), 'user-a');
    final Map<String, AccountRow> accounts = <String, AccountRow>{
      for (final AccountRow row in await device.accountDao.getAccounts())
        row.userId: row,
    };
    expect(
      accounts.keys,
      unorderedEquals(<String>['user-a', 'user-b', 'user-c']),
    );
    expect(accounts['user-a']!.email, 'ada@example.com');
    expect(
      accountInstanceKey(accounts['user-b']!.instanceSnapshotJson),
      'example.org',
    );
    expect(accounts['user-c']!.isValid, isFalse);
    expect(
      (await device.pushRegistrationDao.getForUser('user-a'))!.endpointUrl,
      'https://push.example.com',
    );
    expect(
      await device.pushRegistrationDao.getVapidForInstance('example.org'),
      'vapid',
    );
    expect(await device.localSettingsDao.loadAll(), hasLength(1));
    expect(await device.recentInstancesDao.getRecentInstances(), hasLength(1));

    final FluxerDatabase first = await openAccount('user-a', device);
    expect((await first.composerDraftDao.getDraft('1'))?.content, 'draft');
    expect(await first.userPreferencesDao.getEmojiSkinTone('user-a'), 'a-tone');
    expect(await first.userPreferencesDao.getPreferences('user-b'), isNull);
    final List<QueryRow> tables = await first
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .get();
    expect(
      tables.map((QueryRow row) => row.read<String>('name')),
      isNot(contains('auth_sessions')),
    );

    final FluxerDatabase second = await openAccount('user-b', device);
    expect(
      await second.userPreferencesDao.getEmojiSkinTone('user-b'),
      'b-tone',
    );
    expect(await device.pendingPreferencesDao.getAll(), isEmpty);
  }

  test('moves every account into its own file', () async {
    await createLegacy();

    await splitLegacyDatabase(files: files, open: _open);

    await expectSplit();
  });

  for (final SplitStage stage in SplitStage.values) {
    test('finishes after stopping at ${stage.name}', () async {
      await createLegacy();

      await expectLater(
        splitLegacyDatabase(
          files: files,
          open: _open,
          onStage: (SplitStage reached) {
            if (reached == stage) {
              throw StateError('stopped');
            }
          },
        ),
        throwsStateError,
      );
      await splitLegacyDatabase(files: files, open: _open);

      await expectSplit();
    });
  }

  test('does nothing on a new install', () async {
    await splitLegacyDatabase(files: files, open: _open);

    expect(root.listSync(), isEmpty);
  });

  test('drops content that no account finished loading', () async {
    await createLegacy(settingsOwners: const <String>[]);

    await splitLegacyDatabase(files: files, open: _open);

    expect(files.legacy.existsSync(), isFalse);
    expect(files.account('user-a').existsSync(), isFalse);
    final FluxerDatabase account = await openAccount(
      'user-a',
      await openDevice(),
    );
    expect(
      await account.userPreferencesDao.getEmojiSkinTone('user-a'),
      'a-tone',
    );
  });

  test('gives mixed content to the account in use', () async {
    await createLegacy(settingsOwners: const <String>['user-b', 'user-a']);

    await splitLegacyDatabase(files: files, open: _open);

    expect(files.account('user-a').existsSync(), isTrue);
    expect(files.account('user-b').existsSync(), isFalse);
  });

  test('hands old plain tokens to secure storage first', () async {
    await createLegacy();
    final Database raw = sqlite3.open(files.legacy.path);
    raw
      ..execute('ALTER TABLE auth_sessions ADD COLUMN token TEXT')
      ..execute(
        "UPDATE auth_sessions SET token = 'secret-b' "
        "WHERE user_id = 'user-b'",
      )
      ..close();
    final Map<String, String> saved = <String, String>{};

    await splitLegacyDatabase(
      files: files,
      open: _open,
      saveLegacyToken: ({required String userId, required String token}) async {
        saved[userId] = token;
      },
    );

    expect(saved, <String, String>{'user-b': 'secret-b'});
    expect(
      utf8.decode(files.device.readAsBytesSync(), allowMalformed: true),
      isNot(contains('secret-b')),
    );
  });

  test('refuses a file that belongs to another account', () async {
    await createLegacy();
    await splitLegacyDatabase(files: files, open: _open);
    final FluxerDatabase owned = await openAccount(
      'user-a',
      await openDevice(),
    );
    await owned.customSelect('SELECT 1').get();
    await owned.close();

    final FluxerDatabase wrong = FluxerDatabase.forTesting(
      _open(files.account('user-a')),
      ownerUserId: 'user-b',
    );
    addTearDown(wrong.close);

    await expectLater(
      wrong.customSelect('SELECT 1').get(),
      throwsA(isA<AccountDatabaseOwnerMismatch>()),
    );
  });
}
