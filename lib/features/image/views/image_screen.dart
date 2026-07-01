import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

class ImageScreen extends StatelessWidget {
  const ImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.imageTitle)),
      body: const Center(child: Text('Image Screen')),
    );
  }
}