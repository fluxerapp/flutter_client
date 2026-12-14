import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStoreOverlap extends SingleChildRenderObjectWidget {
  const PremiumStoreOverlap({
    required this.overlap,
    required super.child,
    super.key,
  });

  final double overlap;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderPremiumStoreOverlap(overlap);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderPremiumStoreOverlap renderObject,
  ) {
    renderObject.overlap = overlap;
  }
}

class RenderPremiumStoreOverlap extends RenderShiftedBox {
  RenderPremiumStoreOverlap(this._overlap) : super(null);

  double _overlap;

  double get overlap => _overlap;

  set overlap(double value) {
    if (value != _overlap) {
      _overlap = value;
      markNeedsLayout();
    }
  }

  @override
  void performLayout() {
    final RenderBox? child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    child.layout(constraints, parentUsesSize: true);
    (child.parentData! as BoxParentData).offset = Offset(0, -_overlap);
    size = constraints.constrain(
      Size(child.size.width, math.max(0, child.size.height - _overlap)),
    );
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    final RenderBox? child = this.child;
    if (child == null) {
      return false;
    }
    final Offset offset = (child.parentData! as BoxParentData).offset;
    if (!(offset & child.size).contains(position)) {
      return false;
    }
    if (hitTestChildren(result, position: position)) {
      result.add(BoxHitTestEntry(this, position));
      return true;
    }
    return false;
  }

  @override
  Rect get paintBounds =>
      Rect.fromLTWH(0, -_overlap, size.width, size.height + _overlap);
}
