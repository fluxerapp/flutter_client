import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart'
    show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:flutter/services.dart' show MethodCall, MethodChannel;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/data/chat_wallpaper_file_store.dart';
import 'package:fluxer_app/features/chat/wallpaper/chat_wallpaper.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as path_lib;

Uint8List _solidPng({required int r, required int g, required int b}) {
  final img.Image image = img.Image(width: 8, height: 8);
  img.fill(image, color: img.ColorRgb8(r, g, b));
  return Uint8List.fromList(img.encodePng(image));
}

void main() {
  group('sampleChatWallpaperLuminance', () {
    test('near-black images resolve to a dark tone', () {
      final double? luminance = sampleChatWallpaperLuminance(
        _solidPng(r: 8, g: 8, b: 16),
      );
      expect(luminance, isNotNull);
      expect(luminance, lessThan(kChatWallpaperLuminanceCutoff));
      expect(chatWallpaperToneFromLuminance(luminance!), Brightness.dark);
    });

    test('near-white images resolve to a light tone', () {
      final double? luminance = sampleChatWallpaperLuminance(
        _solidPng(r: 250, g: 250, b: 250),
      );
      expect(luminance, isNotNull);
      expect(luminance, greaterThan(kChatWallpaperLuminanceCutoff));
      expect(chatWallpaperToneFromLuminance(luminance!), Brightness.light);
    });
  });

  group('ChatWallpaperFileStore', () {
    late Directory root;
    late Directory documents;
    late Directory support;

    setUp(() {
      TestWidgetsFlutterBinding.ensureInitialized();
      root = Directory.systemTemp.createTempSync('wallpaper_store_test');
      documents = Directory(path_lib.join(root.path, 'documents'))
        ..createSync();
      support = Directory(path_lib.join(root.path, 'support'))..createSync();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (MethodCall call) async => switch (call.method) {
              'getApplicationDocumentsDirectory' => documents.path,
              'getApplicationSupportDirectory' => support.path,
              _ => null,
            },
          );
    });

    tearDown(() {
      debugDefaultTargetPlatformOverride = null;
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            null,
          );
      root.deleteSync(recursive: true);
    });

    File wallpaperIn(Directory dir) =>
        File(path_lib.join(dir.path, 'chat_wallpaper', 'u1.jpg'));

    test('iOS saves a new wallpaper under Application Support', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      final String? saved = await const ChatWallpaperFileStore().saveForUser(
        userId: 'u1',
        bytes: Uint8List.fromList(<int>[1, 2, 3]),
      );
      expect(
        saved,
        wallpaperIn(support).path,
        reason: 'iOS app data must not live in Documents',
      );
      expect(
        wallpaperIn(documents).existsSync(),
        isFalse,
        reason: 'nothing may be written to Documents',
      );
    });

    test('iOS moves a wallpaper left in Documents on lookup', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      wallpaperIn(documents)
        ..createSync(recursive: true)
        ..writeAsBytesSync(<int>[7, 8, 9]);
      final String? found = await const ChatWallpaperFileStore()
          .existingPathForUser('u1');
      expect(
        found,
        wallpaperIn(support).path,
        reason: 'lookup returns the Application Support path',
      );
      expect(wallpaperIn(support).readAsBytesSync(), <int>[
        7,
        8,
        9,
      ], reason: 'the wallpaper bytes survive the move');
      expect(
        wallpaperIn(documents).existsSync(),
        isFalse,
        reason: 'the Documents copy is gone after the move',
      );
    });

    test('Android keeps Documents and moves nothing', () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      const ChatWallpaperFileStore store = ChatWallpaperFileStore();
      wallpaperIn(support)
        ..createSync(recursive: true)
        ..writeAsBytesSync(<int>[4]);
      expect(
        await store.existingPathForUser('u1'),
        isNull,
        reason: 'Android never looks in Application Support',
      );
      final String? saved = await store.saveForUser(
        userId: 'u1',
        bytes: Uint8List.fromList(<int>[5]),
      );
      expect(
        saved,
        wallpaperIn(documents).path,
        reason: 'Android stores in Documents',
      );
      expect(wallpaperIn(support).readAsBytesSync(), <int>[
        4,
      ], reason: 'the Application Support file is untouched');
    });
  });
}
