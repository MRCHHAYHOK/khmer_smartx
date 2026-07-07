import 'package:flutter/material.dart';

class ScannerCorner extends StatelessWidget {
  final Alignment alignment;

  const ScannerCorner({
    super.key,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    const double size = 36;
    const double thickness = 4;
    const Color color = Colors.white;

    BorderSide border = const BorderSide(
      color: color,
      width: thickness,
    );

    Border borderStyle;

    if (alignment == Alignment.topLeft) {
      borderStyle = Border(
        top: border,
        left: border,
      );
    } else if (alignment == Alignment.topRight) {
      borderStyle = Border(
        top: border,
        right: border,
      );
    } else if (alignment == Alignment.bottomLeft) {
      borderStyle = Border(
        bottom: border,
        left: border,
      );
    } else {
      borderStyle = Border(
        bottom: border,
        right: border,
      );
    }

    return Align(
      alignment: alignment,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          border: borderStyle,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}