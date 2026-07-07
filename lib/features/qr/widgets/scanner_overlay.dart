import 'package:flutter/material.dart';

import 'animated_scan_line.dart';
import 'scanner_corner.dart';

class ScannerOverlay extends StatelessWidget {
  const ScannerOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Center(
        child: SizedBox(
          width: 250,
          height: 250,
          child: Stack(
            children: const [

              /// Animated Line
              AnimatedScanLine(),

              /// Corners
              ScannerCorner(alignment: Alignment.topLeft),
              ScannerCorner(alignment: Alignment.topRight),
              ScannerCorner(alignment: Alignment.bottomLeft),
              ScannerCorner(alignment: Alignment.bottomRight),
            ],
          ),
        ),
      ),
    );
  }
}