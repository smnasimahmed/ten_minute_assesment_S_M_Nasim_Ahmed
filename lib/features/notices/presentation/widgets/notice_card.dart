import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/strings/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isOpened,
    required this.onTap,
  });

  final Notice notice;
  final bool isOpened;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final language = context.locale.languageCode;
    final isBangla = language == 'bn';
    final time = DateFormat.jm(language)
        .format(DateFormat('HH:mm:ss', 'en').parse(notice.publishedAt));

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: notice.isRead && !isOpened ? 0.55 : 1,
      child: Card.outlined(
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          onTap: onTap,
          child: AnimatedSize(
            duration: const Duration(milliseconds: 200),
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    child: Icon(_icon, color: AppColors.primary),
                  ),
                  title: Text(
                    isBangla ? notice.titleBn : notice.titleEn,
                    style: TextStyle(
                      fontWeight: notice.isRead
                          ? FontWeight.normal
                          : FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '$time · ${'category.${notice.category}'.tr()}',
                  ),
                  trailing: notice.isRead
                      ? null
                      : Text(
                          AppStrings.newLabel.tr(),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
                if (isOpened)
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.large),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(isBangla ? notice.bodyBn : notice.bodyEn),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData get _icon => switch (notice.category) {
    'exams' => Icons.campaign_outlined,
    'classes' => Icons.videocam_outlined,
    _ => Icons.description_outlined,
  };
}
