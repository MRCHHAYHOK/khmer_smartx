import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

class PdfScreen extends StatelessWidget {
  const PdfScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.pdfTitle)),
      body: const Center(child: Text('PDF Screen')),
    );
  }
}
