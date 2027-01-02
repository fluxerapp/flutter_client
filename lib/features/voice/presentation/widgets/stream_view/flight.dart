import 'package:fluxer_app/material_ui.dart';

class StreamFlight {
  StreamFlight(this._controller, {required Rect rect, required double presence})
    : _from = rect,
      _to = rect,
      _presenceFrom = presence,
      _presenceTo = presence;

  final AnimationController _controller;
  Rect _from;
  Rect _to;
  double _presenceFrom;
  double _presenceTo;
  Curve _curve = Curves.linear;

  Listenable get animation => _controller;

  Rect get target => _to;

  double get _t => _curve.transform(_controller.value.clamp(0.0, 1.0));

  Rect get rect => Rect.lerp(_from, _to, _t)!;

  double get presence => _presenceFrom + (_presenceTo - _presenceFrom) * _t;

  late final Animation<double> presenceAnimation = _FlightPresence(this);

  void jumpTo(Rect rect, {double presence = 1}) {
    _from = rect;
    _to = rect;
    _presenceFrom = presence;
    _presenceTo = presence;
    _controller.value = 1;
  }

  TickerFuture flyTo(
    Rect rect, {
    required Duration duration,
    required Curve curve,
    double presence = 1,
  }) {
    final Rect start = this.rect;
    final double startPresence = this.presence;
    if (duration <= Duration.zero) {
      jumpTo(rect, presence: presence);
      return TickerFuture.complete();
    }
    _curve = curve;
    _from = start;
    _to = rect;
    _presenceFrom = startPresence;
    _presenceTo = presence;
    _controller.duration = duration;
    return _controller.forward(from: 0);
  }
}

class _FlightPresence extends Animation<double>
    with AnimationWithParentMixin<double> {
  _FlightPresence(this._flight);

  final StreamFlight _flight;

  @override
  Animation<double> get parent => _flight._controller;

  @override
  double get value => _flight.presence.clamp(0, 1);
}
