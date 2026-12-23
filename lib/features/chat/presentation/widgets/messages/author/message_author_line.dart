import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/local_day_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/item/author_tags.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/timestamp/timestamp_tooltip.dart';
import 'package:fluxer_app/features/chat/utils/messages/timestamp_format.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

const double kMessageAuthorFontSize = 16;
const double kMessageAuthorLineHeight = 22;

const double _kRoleIconGap = 4;
const double _kTagGap = 5.6;
const double _kTimestampGap = 7.2;
const double _kSilentIndicatorGap = 4;
const double _kCompactPrefixGap = 4;
const double _kTimestampOpacity = 0.6;

double messageAuthorBaselineShift(TextScaler scaler, double fontSize) =>
    (FluxerFonts.sansAscent - FluxerFonts.sansDescent) /
    2 *
    (scaler.scale(kMessageAuthorFontSize) - scaler.scale(fontSize));

double _lineBoxBaseline(double lineHeight, double fontSize) {
  final double ascent = (fontSize * FluxerFonts.sansAscent).roundToDouble();
  final double descent = (fontSize * FluxerFonts.sansDescent).roundToDouble();
  return ((lineHeight - ascent - descent) / 2).floorToDouble() + ascent;
}

class MessageAuthorTextScale extends InheritedWidget {
  const MessageAuthorTextScale({
    required this.textScaler,
    required super.child,
    super.key,
  });

  final TextScaler textScaler;

  static TextScaler of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<MessageAuthorTextScale>()
          ?.textScaler ??
      MediaQuery.textScalerOf(context);

  @override
  bool updateShouldNotify(MessageAuthorTextScale oldWidget) =>
      textScaler != oldWidget.textScaler;
}

class MessageAuthorLine extends StatelessWidget {
  const MessageAuthorLine({
    required this.name,
    this.tags = const <MessageAuthorTagKind>[],
    this.roleIcon,
    this.avatar,
    this.timestamp,
    this.silentIndicator,
    this.compact = false,
    this.preview = false,
    super.key,
  });

  final Widget name;
  final List<MessageAuthorTagKind> tags;
  final Widget? roleIcon;
  final Widget? avatar;
  final Widget? timestamp;
  final Widget? silentIndicator;
  final bool compact;
  final bool preview;

  @override
  Widget build(BuildContext context) {
    final TextScaler textScaler = MessageAuthorTextScale.of(context);
    final double fontSize = textScaler.scale(kMessageAuthorFontSize);
    final double scale = fontSize / kMessageAuthorFontSize;
    final double xHeightMiddle = fontSize * FluxerFonts.sansXHeight / 2;
    final double lineMiddle =
        fontSize * (FluxerFonts.sansAscent - FluxerFonts.sansDescent) / 2;
    final double timestampLineBaseline = _lineBoxBaseline(
      kMessageAuthorLineHeight * scale,
      textScaler.scale(context.textStyles.timestamp.fontSize!),
    );
    final List<Widget> lead = <Widget>[
      if (compact)
        for (final MessageAuthorTagKind kind in tags)
          _AuthorLinePart(
            gap: _kCompactPrefixGap * scale,
            middle: xHeightMiddle,
            snap: true,
            child: MessageAuthorTag(kind: kind),
          ),
      if (avatar case final Widget avatar)
        _AuthorLinePart(
          gap: _kCompactPrefixGap * scale,
          middle: xHeightMiddle,
          child: avatar,
        ),
    ];
    final Widget? roleIcon = this.roleIcon;
    final Widget? timestamp = this.timestamp;
    final Widget? silentIndicator = this.silentIndicator;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: textScaler),
      child: _AuthorLineFlow(
        devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
        children: <Widget>[
          ...lead,
          _AuthorLinePart(
            gap: lead.isEmpty ? 0 : _kCompactPrefixGap * scale,
            isName: true,
            child: name,
          ),
          if (roleIcon != null)
            _AuthorLinePart(
              gap: _kRoleIconGap * scale,
              middle: lineMiddle,
              child: roleIcon,
            ),
          if (!compact)
            for (final MessageAuthorTagKind kind in tags)
              _AuthorLinePart(
                gap: _kTagGap * scale,
                breakBefore: preview,
                middle: preview ? null : xHeightMiddle,
                snap: true,
                child: MessageAuthorTag(kind: kind),
              ),
          if (timestamp != null)
            _AuthorLinePart(
              gap: _kTimestampGap * scale,
              breakBefore: true,
              keepGapOnWrap: !preview,
              wrapBaseline: timestampLineBaseline,
              child: timestamp,
            ),
          if (silentIndicator != null)
            _AuthorLinePart(
              gap: _kSilentIndicatorGap * scale,
              middle: xHeightMiddle,
              child: silentIndicator,
            ),
        ],
      ),
    );
  }
}

class MessageAuthorTimestamp extends ConsumerWidget {
  const MessageAuthorTimestamp({required this.timestamp, super.key});

  final DateTime timestamp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Color muted = context.colors.textPrimaryMuted;
    return MessageTimestampTooltip(
      timestamp: timestamp,
      child: Text(
        formatMessageTimestamp(
          timestamp.toLocal(),
          FluxerLocalizations.of(context),
          Localizations.localeOf(context).toString(),
          use12Hour: ref.watch(use12HourTimeFormatProvider),
          now: ref.watch(localDayProvider),
        ),
        style: context.textStyles.timestamp.copyWith(
          color: muted.withValues(alpha: muted.a * _kTimestampOpacity),
        ),
        softWrap: false,
      ),
    );
  }
}

typedef _PartSpec = ({
  double gap,
  bool isName,
  bool breakBefore,
  bool keepGapOnWrap,
  double? wrapBaseline,
  double? middle,
  bool snap,
});

class _AuthorLinePartData extends ContainerBoxParentData<RenderBox> {
  _PartSpec spec = (
    gap: 0,
    isName: false,
    breakBefore: false,
    keepGapOnWrap: false,
    wrapBaseline: null,
    middle: null,
    snap: false,
  );
}

class _AuthorLinePart extends ParentDataWidget<_AuthorLinePartData> {
  const _AuthorLinePart({
    required double gap,
    required super.child,
    bool isName = false,
    bool breakBefore = false,
    bool keepGapOnWrap = false,
    double? wrapBaseline,
    double? middle,
    bool snap = false,
  }) : spec = (
         gap: gap,
         isName: isName,
         breakBefore: breakBefore,
         keepGapOnWrap: keepGapOnWrap,
         wrapBaseline: wrapBaseline,
         middle: middle,
         snap: snap,
       );

  final _PartSpec spec;

  @override
  void applyParentData(RenderObject renderObject) {
    final _AuthorLinePartData data =
        renderObject.parentData! as _AuthorLinePartData;
    if (data.spec != spec) {
      data.spec = spec;
      renderObject.parent?.markNeedsLayout();
    }
  }

  @override
  Type get debugTypicalAncestorWidgetClass => _AuthorLineFlow;
}

class _AuthorLineFlow extends MultiChildRenderObjectWidget {
  const _AuthorLineFlow({
    required this.devicePixelRatio,
    required super.children,
  });

  final double devicePixelRatio;

  @override
  _RenderAuthorLineFlow createRenderObject(BuildContext context) =>
      _RenderAuthorLineFlow(Directionality.of(context), devicePixelRatio);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderAuthorLineFlow renderObject,
  ) {
    renderObject
      ..textDirection = Directionality.of(context)
      ..devicePixelRatio = devicePixelRatio;
  }
}

class _RenderAuthorLineFlow extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _AuthorLinePartData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _AuthorLinePartData> {
  _RenderAuthorLineFlow(this._textDirection, this._devicePixelRatio);

  TextDirection _textDirection;
  double _devicePixelRatio;

  double get devicePixelRatio => _devicePixelRatio;

  set devicePixelRatio(double value) {
    if (_devicePixelRatio != value) {
      _devicePixelRatio = value;
      markNeedsLayout();
    }
  }

  TextDirection get textDirection => _textDirection;

  set textDirection(TextDirection value) {
    if (_textDirection != value) {
      _textDirection = value;
      markNeedsLayout();
    }
  }

  List<double> _baselines = const <double>[0];

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _AuthorLinePartData) {
      child.parentData = _AuthorLinePartData();
    }
  }

  _AuthorLinePartData _data(RenderBox child) =>
      child.parentData! as _AuthorLinePartData;

  List<RenderBox> get _children {
    final List<RenderBox> out = <RenderBox>[];
    RenderBox? child = firstChild;
    while (child != null) {
      out.add(child);
      child = _data(child).nextSibling;
    }
    return out;
  }

  RenderBox? get _name {
    for (final RenderBox child in _children) {
      if (_data(child).spec.isName) {
        return child;
      }
    }
    return null;
  }

  Size _flow(
    BoxConstraints constraints,
    Size Function(RenderBox child, BoxConstraints c) sizeOf, {
    required bool place,
  }) {
    final double maxWidth = constraints.maxWidth;
    final List<RenderBox> children = _children;
    final Map<RenderBox, Size> sizes = <RenderBox, Size>{};
    final BoxConstraints loose = BoxConstraints(maxWidth: maxWidth);
    double headOthers = 0;
    bool inHead = true;
    for (final RenderBox child in children) {
      final _PartSpec spec = _data(child).spec;
      if (spec.breakBefore) {
        inHead = false;
      }
      if (spec.isName) {
        continue;
      }
      final Size size = sizeOf(child, loose);
      sizes[child] = size;
      if (inHead && size.width > 0) {
        headOthers += spec.gap + size.width;
      }
    }
    final RenderBox? name = _name;
    if (name != null) {
      final double nameGap = _data(name).spec.gap;
      sizes[name] = sizeOf(
        name,
        BoxConstraints(maxWidth: math.max(0, maxWidth - headOthers - nameGap)),
      );
    }
    final double lineExtent = name == null
        ? kMessageAuthorLineHeight
        : sizes[name]!.height;
    final List<List<RenderBox>> units = <List<RenderBox>>[];
    for (final RenderBox child in children) {
      if (units.isEmpty || _data(child).spec.breakBefore) {
        units.add(<RenderBox>[]);
      }
      units.last.add(child);
    }
    double x = 0;
    int line = 0;
    final List<double?> wrapBaselines = <double?>[null];
    double widest = 0;
    bool lineHasContent = false;
    final Map<RenderBox, double> xs = <RenderBox, double>{};
    final Map<RenderBox, int> lines = <RenderBox, int>{};
    for (final List<RenderBox> unit in units) {
      final List<RenderBox> visible = unit
          .where((RenderBox child) => sizes[child]!.width > 0)
          .toList();
      if (visible.isEmpty) {
        continue;
      }
      double unitWidth = 0;
      for (final RenderBox child in visible) {
        unitWidth +=
            (child == visible.first ? 0 : _data(child).spec.gap) +
            sizes[child]!.width;
      }
      final _PartSpec first = _data(visible.first).spec;
      final double gap = lineHasContent ? first.gap : 0;
      if (lineHasContent && x + gap + unitWidth > maxWidth + 0.01) {
        line += 1;
        wrapBaselines.add(first.wrapBaseline);
        x = first.keepGapOnWrap ? first.gap : 0;
      } else {
        x += gap;
      }
      for (final RenderBox child in visible) {
        if (child != visible.first) {
          x += _data(child).spec.gap;
        }
        xs[child] = x;
        lines[child] = line;
        x += sizes[child]!.width;
      }
      lineHasContent = true;
      widest = math.max(widest, x);
    }
    final Size size = constraints.constrain(
      Size(widest, (line + 1) * lineExtent),
    );
    if (place) {
      final double nameBaseline = name == null
          ? lineExtent
          : name.getDistanceToBaseline(TextBaseline.alphabetic) ?? lineExtent;
      _baselines = <double>[
        for (final double? baseline in wrapBaselines) baseline ?? nameBaseline,
      ];
      for (final RenderBox child in children) {
        final _AuthorLinePartData data = _data(child);
        final Size childSize = sizes[child]!;
        final double left = xs[child] ?? 0;
        final double dx = _textDirection == TextDirection.ltr
            ? left
            : size.width - left - childSize.width;
        final int line = lines[child] ?? 0;
        final double baseline = _baselines[line];
        final double? middle = data.spec.middle;
        double top = middle == null
            ? baseline -
                  (child.getDistanceToBaseline(TextBaseline.alphabetic) ??
                      childSize.height)
            : baseline - middle - childSize.height / 2;
        if (data.spec.snap) {
          top =
              (top * _devicePixelRatio + 1e-6).floorToDouble() /
              _devicePixelRatio;
        }
        data.offset = Offset(dx, line * lineExtent + top);
      }
    }
    return size;
  }

  @override
  double computeMinIntrinsicWidth(double height) {
    double widest = 0;
    double unit = 0;
    bool first = true;
    for (final RenderBox child in _children) {
      final _PartSpec spec = _data(child).spec;
      if (spec.breakBefore) {
        widest = math.max(widest, unit);
        unit = 0;
        first = true;
      }
      final double width = spec.isName
          ? child.getMinIntrinsicWidth(height)
          : child.getMaxIntrinsicWidth(height);
      if (width > 0) {
        unit += (first ? 0 : spec.gap) + width;
        first = false;
      }
    }
    return math.max(widest, unit);
  }

  @override
  double computeMaxIntrinsicWidth(double height) {
    double total = 0;
    bool first = true;
    for (final RenderBox child in _children) {
      final double width = child.getMaxIntrinsicWidth(height);
      if (width > 0) {
        total += (first ? 0 : _data(child).spec.gap) + width;
        first = false;
      }
    }
    return total;
  }

  @override
  double computeMinIntrinsicHeight(double width) =>
      getDryLayout(BoxConstraints(maxWidth: width)).height;

  @override
  double computeMaxIntrinsicHeight(double width) =>
      getDryLayout(BoxConstraints(maxWidth: width)).height;

  @override
  Size computeDryLayout(BoxConstraints constraints) => _flow(
    constraints,
    (RenderBox child, BoxConstraints c) => child.getDryLayout(c),
    place: false,
  );

  @override
  double? computeDryBaseline(
    BoxConstraints constraints,
    TextBaseline baseline,
  ) {
    final RenderBox? name = _name;
    if (name == null) {
      return null;
    }
    double others = 0;
    for (final RenderBox child in _children) {
      final _PartSpec spec = _data(child).spec;
      if (spec.breakBefore) {
        break;
      }
      if (!spec.isName) {
        final double width = child
            .getDryLayout(BoxConstraints(maxWidth: constraints.maxWidth))
            .width;
        if (width > 0) {
          others += spec.gap + width;
        }
      }
    }
    return name.getDryBaseline(
      BoxConstraints(
        maxWidth: math.max(
          0,
          constraints.maxWidth - others - _data(name).spec.gap,
        ),
      ),
      baseline,
    );
  }

  @override
  double? computeDistanceToActualBaseline(TextBaseline baseline) =>
      _baselines.first;

  @override
  void performLayout() {
    size = _flow(constraints, (RenderBox child, BoxConstraints c) {
      child.layout(c, parentUsesSize: true);
      return child.size;
    }, place: true);
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
