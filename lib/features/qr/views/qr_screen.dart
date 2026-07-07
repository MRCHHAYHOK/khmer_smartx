import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../widgets/scanner_bottom_actions.dart';
import '../widgets/scanner_overlay.dart';

class QrScreen extends StatefulWidget {
  const QrScreen({super.key});

  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
  final MobileScannerController controller = MobileScannerController();

  bool _isTorchOn = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _toggleFlash() async {
    await controller.toggleTorch();

    setState(() {
      _isTorchOn = !_isTorchOn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [

          /// Camera
          MobileScanner(
            controller: controller,
            onDetect: (_) {},
          ),

          /// Scanner Overlay
          const ScannerOverlay(),

          /// Top Bar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// Close
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.black54,
                    child: IconButton(
                      onPressed: () {
                        context.go('/home');
                      },
                      icon: const Icon(
                        Icons.close,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Row(
                    children: [

                      /// Flip
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.black54,
                        child: IconButton(
                          onPressed: () async {
                            await controller.switchCamera();
                          },
                          icon: const Icon(
                            Icons.flip_camera_android,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// Flash
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.black54,
                        child: IconButton(
                          onPressed: _toggleFlash,
                          icon: Icon(
                            _isTorchOn
                                ? Icons.flash_on
                                : Icons.flash_off,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          /// Title
          Positioned(
            top: 120,
            left: 0,
            right: 0,
            child: Column(
              children: const [

                Text(
                  "QR Scanner",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 12),

                Text(
                  "Place QR code inside the frame",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          /// Bottom Buttons
          const ScannerBottomActions(),
        ],
      ),
    );
  }
}