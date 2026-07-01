import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.premiumTitle)),
      body: const Center(child: Text('Premium Screen')),
    );
  }
}
