import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:fluxer_voice_native/testing.dart';

void main() {
  late FakeHost host;
  late FakeBackend backend;
  late EngineClient client;
  late EngineVideo video;

  void open() {
    host = FakeHost();
    backend = FakeBackend();
    client = EngineClient(backend, host, videoCodecs: testVideoCodecs);
    video = client.openVideo(4, 'owner');
  }

  Widget view({BoxFit fit = BoxFit.contain, bool mirror = false}) =>
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(
            width: 300,
            height: 300,
            child: EngineVideoView(video: video, fit: fit, mirror: mirror),
          ),
        ),
      );

  testWidgets('opens one texture for every widget and closes it last', (
    WidgetTester tester,
  ) async {
    open();
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          children: <Widget>[
            Expanded(
              child: EngineVideoView(video: video, fit: BoxFit.contain),
            ),
            Expanded(
              child: EngineVideoView(video: video, fit: BoxFit.cover),
            ),
          ],
        ),
      ),
    );
    await tester.pump();
    expect(host.log, <String>['createView:4:owner']);
    await tester.pumpWidget(view());
    await tester.pump();
    expect(host.log, <String>['createView:4:owner']);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect(host.log, <String>['createView:4:owner', 'disposeView:1']);
  });

  testWidgets('reports how large the video is on screen', (
    WidgetTester tester,
  ) async {
    open();
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(view());
    expect(video.extent.value, isNull);
    await tester.pump(const Duration(milliseconds: 250));
    expect(video.extent.value!.pixels, 600 * 600);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 250));
    expect(video.extent.value!.pixels, 600 * 600);
  });

  for (final (TargetPlatform platform, int framerate)
      in <(TargetPlatform, int)>[
        (TargetPlatform.android, 60),
        (TargetPlatform.iOS, 60),
        (TargetPlatform.macOS, 120),
      ]) {
    testWidgets('asks for at most $framerate fps on ${platform.name}', (
      WidgetTester tester,
    ) async {
      open();
      tester.view.display.refreshRate = 120;
      addTearDown(tester.view.display.reset);
      debugDefaultTargetPlatformOverride = platform;
      await tester.pumpWidget(view());
      await tester.pump(const Duration(milliseconds: 250));
      debugDefaultTargetPlatformOverride = null;
      expect(video.extent.value!.framerate, framerate);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('shows the texture at the size the decoder reports', (
    WidgetTester tester,
  ) async {
    open();
    await tester.pumpWidget(view());
    await tester.pump();
    expect(find.byType(Texture), findsNothing);
    host.listener!.onViewSize(1, 1280, 640);
    await tester.pump();
    expect(video.size, const Size(1280, 640));
    expect(tester.getSize(find.byType(Texture)), const Size(1280, 640));
    final Rect shown = tester.getRect(find.byType(Texture));
    expect(shown.width, moreOrLessEquals(300));
    expect(shown.height, moreOrLessEquals(150));
  });

  testWidgets('the engine can report the size before the view is ready', (
    WidgetTester tester,
  ) async {
    open();
    backend.emit('view_size', <String, Object?>{
      'view': 1,
      'width': 640,
      'height': 360,
    });
    await tester.pumpWidget(view());
    await tester.pump();
    await tester.pump();
    expect(video.size, const Size(640, 360));
    backend.emit('view_size', <String, Object?>{
      'view': 1,
      'width': 1280,
      'height': 720,
    });
    await tester.pump();
    expect(tester.getSize(find.byType(Texture)), const Size(1280, 720));
  });

  testWidgets('a closed video lets go of its texture', (
    WidgetTester tester,
  ) async {
    open();
    await tester.pumpWidget(view());
    await tester.pump();
    host.listener!.onViewSize(1, 640, 360);
    video.close();
    await tester.pump();
    await tester.pump();
    expect(host.log.last, 'disposeView:1');
    expect(find.byType(Texture), findsNothing);
  });

  testWidgets('a texture that fails to open is tried again', (
    WidgetTester tester,
  ) async {
    open();
    host.viewError = StateError('no texture');
    await tester.pumpWidget(view());
    await tester.pump();
    expect(video.viewId, isNull);
    host.viewError = null;
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(view());
    await tester.pump();
    expect(video.viewId, 1);
  });
}
