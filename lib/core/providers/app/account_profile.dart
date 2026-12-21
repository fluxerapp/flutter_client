import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_dart/export.dart';

Future<void> saveAccountProfile(Ref ref, UserPrivateResponse user) => ref
    .read(deviceDatabaseProvider)
    .accountDao
    .updateProfile(
      userId: user.id,
      username: user.username,
      globalName: user.globalName,
      discriminator: user.discriminator,
      avatar: user.avatar,
      email: user.email,
    );
