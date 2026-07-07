import 'package:flutter/material.dart';

import '../../../core/constants/app_spacing.dart';
import 'tool_card.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("🔥 Quick Actions", style: Theme.of(context).textTheme.titleLarge),

        const SizedBox(height: AppSpacing.md),

        SizedBox(
          height: 170,
          child: Row(
            children: [
              Expanded(
                child: ToolCard(
                  icon: Icons.qr_code_scanner,
                  title: "QR Scanner",
                  subtitle: "Scan QR instantly",
                  onTap: () {},
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: ToolCard(
                  icon: Icons.picture_as_pdf,
                  title: "PDF Tools",
                  subtitle: "Merge & Compress",
                  onTap: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
