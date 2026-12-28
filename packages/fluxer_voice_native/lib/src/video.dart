import 'dart:async';

import 'package:flutter/widgets.dart';

abstract interface class EngineVideoViews {
  Future<int> openView(EngineVideo video);

  Future<void> closeView(int viewId);
}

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

  void retain() {
    _holders++;
    _sync();
  }

  void release() {
    _holders--;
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
      oldWidget.video.release();
    }
  }

  @override
  void dispose() {
    widget.video.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
