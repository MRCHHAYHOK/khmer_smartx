import 'package:flutter/material.dart';

import '../../../core/constants/app_text_styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "👋 Good Morning",
          style: AppTextStyles.body,
        ),
        SizedBox(height: 8),
        Text(
          "KhmerSmartX",
          style: AppTextStyles.headlineMedium,
        ),
      ],
    );
  }
}