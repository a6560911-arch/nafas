// Scales the 1170 x 2532 design canvas onto the phone screen.
import 'package:flutter/material.dart';

/// Every Nafas screen is drawn on a 1170 x 2532 canvas (the size the whole
/// hand-drawn world was designed at) and then scaled to whatever the phone is.
class DesignCanvas extends StatelessWidget {
  const DesignCanvas({super.key, required this.child});

  static const Size designSize = Size(1170, 2532);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        final sx = w / designSize.width;
        final sy = h / designSize.height;
        // Taller or wider than the design: keep the art proportional and let the
        // extra space fall outside the frame, the way the web build does.
        final mismatch = (sx - sy).abs() / (sx > sy ? sx : sy) > 0.08;
        final transform = mismatch
            ? (Matrix4.identity()..scaleByDouble(sx > sy ? sx : sy, sx > sy ? sx : sy, 1, 1))
            : Matrix4.diagonal3Values(sx, sy, 1);
        return ClipRect(
          child: OverflowBox(
            alignment: Alignment.topLeft,
            minWidth: designSize.width,
            maxWidth: designSize.width,
            minHeight: designSize.height,
            maxHeight: designSize.height,
            child: Transform(
              transform: transform,
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: designSize.width,
                height: designSize.height,
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}
