import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme.dart';

class NoticeSkeleton extends StatelessWidget {
  const NoticeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;

    Widget box(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
    );

    return ListView.separated(
      padding: const EdgeInsets.all(AppSpacing.large),
      itemCount: 6,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.large),
      itemBuilder: (_, _) => Row(
        children: [
          box(48, 48),
          const SizedBox(width: AppSpacing.medium),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              box(220, 12),
              const SizedBox(height: AppSpacing.small),
              box(130, 12),
            ],
          ),
        ],
      ),
    );
  }
}
