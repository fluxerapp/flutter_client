import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show Display, FlutterView;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:fluxer_voice_native/src/quality.dart';

abstract interface class EngineVideoViews {
  Future<int> openView(EngineVideo video);

  Future<void> closeView(int viewId);
}

@immutable
class EngineViewExtent {
  const EngineViewExtent({required this.pixels, required this.framerate});

  final int pixels;
  final int framerate;

  @override
  bool operator ==(Object other) =>
      other is EngineViewExtent &&
      other.pixels == pixels &&
      other.framerate == framerate;

  @override
  int get hashCode => Object.hash(pixels, framerate);
}

const int _kPhoneFramerateMax = 60;
const Duration _kExtentDelay = Duration(milliseconds: 200);

class EngineVideo extends ChangeNotifier {
  EngineVideo({
    required this._views,
    required this.connection,
    required this.sessionId,
  });

  final EngineVideoViews _views;
  final int connection;
  final String sessionId;

  int _holders = 0;
  int? _viewId;
  Size? _size;
  bool _closed = false;
  Future<void> _work = Future<void>.value();

  String get id => '$connection:$sessionId';

  int? get viewId => _viewId;

  Size? get size => _size;

  bool get hasPicture => _viewId != null && _size != null;

  EngineVideoStatus _status = EngineVideoStatus.playing;

  EngineVideoStatus get status => _status;

  set status(EngineVideoStatus status) {
    if (status != _status) {
      _status = status;
      notifyListeners();
    }
  }

  final Map<Object, EngineViewExtent> _extents = <Object, EngineViewExtent>{};
  final ValueNotifier<EngineViewExtent?> _extent =
      ValueNotifier<EngineViewExtent?>(null);
  Timer? _extentTimer;

  ValueListenable<EngineViewExtent?> get extent => _extent;

  void setExtent(Object view, EngineViewExtent? extent) {
    if (extent == null) {
      _extents.remove(view);
    } else {
      _extents[view] = extent;
    }
    if (_extents.isNotEmpty) {
      _extentTimer ??= Timer(_kExtentDelay, _applyExtent);
    }
  }

  void _applyExtent() {
    _extentTimer = null;
    if (_closed) {
      return;
    }
    EngineViewExtent? largest;
    for (final EngineViewExtent extent in _extents.values) {
      if (largest == null || extent.pixels > largest.pixels) {
        largest = extent;
      }
    }
    _extent.value = largest ?? _extent.value;
  }

  void retain() {
    _holders++;
    _sync();
  }

  void release() {
    _holders--;
    if (_holders == 0) {
      _extentTimer?.cancel();
      _extentTimer = null;
    }
    _sync();
  }

  void setSize(int width, int height) {
    final Size size = Size(width.toDouble(), height.toDouble());
    if (size != _size) {
      _size = size;
      notifyListeners();
    }
  }

  void close() {
    _closed = true;
    _extentTimer?.cancel();
    _sync();
  }

  void _sync() {
    _work = _work.then((_) => _apply()).catchError((Object _) {});
  }

  Future<void> _apply() async {
    final bool wanted = _holders > 0 && !_closed;
    final int? current = _viewId;
    if (wanted && current == null) {
      _viewId = await _views.openView(this);
      notifyListeners();
    } else if (!wanted && current != null) {
      _viewId = null;
      notifyListeners();
      await _views.closeView(current);
    }
  }
}

class EngineVideoView extends StatefulWidget {
  const EngineVideoView({
    required this.video,
    required this.fit,
    this.mirror = false,
    super.key,
  });

  final EngineVideo video;
  final BoxFit fit;
  final bool mirror;

  @override
  State<EngineVideoView> createState() => _EngineVideoViewState();
}

class _EngineVideoViewState extends State<EngineVideoView> {
  EngineViewExtent? _extent;

  void _measure(BoxConstraints constraints) {
    if (!constraints.hasBoundedWidth || !constraints.hasBoundedHeight) {
      return;
    }
    final FlutterView view = View.of(context);
    final Size size =
        constraints.biggest *
        (MediaQuery.maybeDevicePixelRatioOf(context) ?? view.devicePixelRatio);
    final EngineViewExtent extent = EngineViewExtent(
      pixels: (size.width * size.height).round(),
      framerate: _framerate(view),
    );
    if (extent != _extent && extent.pixels > 0) {
      _extent = extent;
      widget.video.setExtent(this, extent);
    }
  }

  int _framerate(FlutterView view) {
    final int refreshRate = view.platformDispatcher.displays.fold(
      0,
      (int highest, Display display) =>
          math.max(highest, display.refreshRate.round()),
    );
    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS ||
      TargetPlatform.android => math.min(refreshRate, _kPhoneFramerateMax),
      _ => refreshRate,
    };
  }

  @override
  void initState() {
    super.initState();
    widget.video.retain();
  }

  @override
  void didUpdateWidget(EngineVideoView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.video, widget.video)) {
      widget.video.retain();
      oldWidget.video
        ..setExtent(this, null)
        ..release();
      _extent = null;
    }
  }

  @override
  void dispose() {
    widget.video
      ..setExtent(this, null)
      ..release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        _measure(constraints);
        return _picture();
      },
    );
  }

  Widget _picture() {
    return ListenableBuilder(
      listenable: widget.video,
      builder: (BuildContext context, _) {
        final int? viewId = widget.video.viewId;
        final Size? size = widget.video.size;
        if (viewId == null || size == null || size.isEmpty) {
          return const SizedBox.expand();
        }
        return ClipRect(
          child: SizedBox.expand(
            child: FittedBox(
              fit: widget.fit,
              child: SizedBox.fromSize(
                size: size,
                child: Transform.flip(
                  flipX: widget.mirror,
                  child: Texture(textureId: viewId),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
