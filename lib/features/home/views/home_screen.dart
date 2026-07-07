import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import '../widgets/all_tools_section.dart';
import '../widgets/home_header.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/quick_actions.dart';
// import '../widgets/all_tools_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               HomeHeader(),
              SizedBox(height: AppSpacing.lg),

              HomeSearchBar(),
              SizedBox(height: AppSpacing.xl),

              QuickActions(),
              SizedBox(height: AppSpacing.xl),

              AllToolsSection(),
            ],
          ),
        ),
      ),
    );
  }
}
