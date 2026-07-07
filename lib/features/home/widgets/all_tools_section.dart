import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_spacing.dart';
import '../../../core/data/tool_data.dart';
import 'tool_card.dart';
import 'tools_grid.dart';

class AllToolsSection extends StatelessWidget {
  const AllToolsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('🧰 All Tools', style: Theme.of(context).textTheme.titleLarge),

        const SizedBox(height: AppSpacing.md),

        ToolsGrid(
          children: ToolData.tools.map((tool) {
            return ToolCard(
              icon: tool.icon,
              title: tool.title,
              subtitle: tool.subtitle,
              onTap: () {
                context.go(tool.route);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}
