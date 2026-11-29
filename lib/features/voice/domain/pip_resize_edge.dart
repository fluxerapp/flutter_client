enum VoicePipResizeEdge {
  top,
  bottom,
  left,
  right,
  topLeft,
  topRight,
  bottomLeft,
  bottomRight;

  bool get touchesLeft => this == left || this == topLeft || this == bottomLeft;
  bool get touchesRight =>
      this == right || this == topRight || this == bottomRight;
  bool get touchesTop => this == top || this == topLeft || this == topRight;
  bool get touchesBottom =>
      this == bottom || this == bottomLeft || this == bottomRight;
}
