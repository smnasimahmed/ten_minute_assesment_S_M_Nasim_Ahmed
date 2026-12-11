import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/fail_switch.dart';
import '../../../../core/strings/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/notice.dart';
import '../../domain/notice_filter.dart';
import '../controller/notice_controller.dart';
import '../controller/notice_state.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_skeleton.dart';
import '../widgets/status_message.dart';

class NoticeView extends ConsumerWidget {
  const NoticeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticeControllerProvider);
    final controller = ref.read(noticeControllerProvider.notifier);

    return Scaffold(
      appBar: _appBar(context, ref, state, controller),
      body: SafeArea(child: _body(context, state, controller)),
    );
  }

  AppBar _appBar(
    BuildContext context,
    WidgetRef ref,
    NoticeState state,
    NoticeController controller,
  ) {
    final isBangla = context.locale.languageCode == 'bn';
    return AppBar(
      title: Badge(
        isLabelVisible: state.unreadCount > 0,
        label: Text('${state.unreadCount}'),
        offset: const Offset(18, -4),
        child: Text(AppStrings.title.tr()),
      ),
      actions: [
        TextButton(
          onPressed: state.unreadCount == 0
              ? null
              : () => _markAll(context, controller),
          child: Text(AppStrings.markAllRead.tr()),
        ),
        IconButton(
          tooltip: AppStrings.language.tr(),
          icon: const Icon(Icons.translate),
          onPressed: () => context.setLocale(Locale(isBangla ? 'en' : 'bn')),
        ),
        if (kDebugMode)
          IconButton(
            tooltip: AppStrings.failNext.tr(),
            icon: const Icon(Icons.bug_report_outlined),
            onPressed: () => ref.read(failSwitchProvider).failNextRequest(),
          ),
      ],
    );
  }

  Widget _body(
    BuildContext context,
    NoticeState state,
    NoticeController controller,
  ) {
    return switch (state.status) {
      LoadStatus.loading => const NoticeSkeleton(),
      LoadStatus.error => StatusMessage(
        icon: Icons.warning_amber_rounded,
        color: AppColors.danger,
        title: AppStrings.errorTitle.tr(),
        message: AppStrings.errorMessage.tr(),
        onRetry: controller.loadNotices,
      ),
      LoadStatus.ready => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _filters(state, controller),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => _refresh(context, controller),
              child: _list(context, state, controller),
            ),
          ),
        ],
      ),
    };
  }

  Widget _filters(NoticeState state, NoticeController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.large),
      child: Wrap(
        spacing: AppSpacing.small,
        children: [
          for (final filter in NoticeFilter.values)
            ChoiceChip(
              label: Text('filter.${filter.name}'.tr()),
              selected: state.filter == filter,
              showCheckmark: false,
              selectedColor: AppColors.primary,
              labelStyle: TextStyle(
                color: state.filter == filter ? Colors.white : null,
              ),
              onSelected: (_) => controller.selectFilter(filter),
            ),
        ],
      ),
    );
  }

  Widget _list(
    BuildContext context,
    NoticeState state,
    NoticeController controller,
  ) {
    final notices = state.visibleNotices;
    if (notices.isEmpty) return _emptyMessage(state);

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.large),
      itemCount: notices.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.small),
      itemBuilder: (_, index) {
        final notice = notices[index];
        return NoticeCard(
          key: ValueKey(notice.id),
          notice: notice,
          isOpened: state.openedId == notice.id,
          onTap: () => _open(context, controller, notice),
        );
      },
    );
  }

  Widget _emptyMessage(NoticeState state) {
    final (title, message) = switch (state.filter) {
      _ when state.notices.isEmpty => (
        AppStrings.emptyTitle,
        AppStrings.emptyMessage,
      ),
      NoticeFilter.unread => (
        AppStrings.caughtUpTitle,
        AppStrings.caughtUpMessage,
      ),
      _ => (AppStrings.categoryEmptyTitle, AppStrings.emptyMessage),
    };
    return StatusMessage(
      icon: Icons.campaign_outlined,
      color: AppColors.primary,
      title: title.tr(),
      message: message.tr(),
    );
  }

  Future<void> _open(
    BuildContext context,
    NoticeController controller,
    Notice notice,
  ) async {
    final saved = await controller.toggleNotice(notice);
    if (saved || !context.mounted) return;
    _showRetry(
      context,
      AppStrings.saveFailed,
      () => _retryOne(context, controller, notice.id),
    );
  }

  Future<void> _retryOne(
    BuildContext context,
    NoticeController controller,
    String id,
  ) async {
    final saved = await controller.markAsRead(id);
    if (saved || !context.mounted) return;
    _showRetry(
      context,
      AppStrings.saveFailed,
      () => _retryOne(context, controller, id),
    );
  }

  Future<void> _markAll(
    BuildContext context,
    NoticeController controller,
  ) async {
    final saved = await controller.markAllAsRead();
    if (saved || !context.mounted) return;
    _showRetry(
      context,
      AppStrings.saveFailed,
      () => _markAll(context, controller),
    );
  }

  Future<void> _refresh(
    BuildContext context,
    NoticeController controller,
  ) async {
    final loaded = await controller.loadNotices();
    if (loaded || !context.mounted) return;
    _showRetry(
      context,
      AppStrings.refreshFailed,
      () => _refresh(context, controller),
    );
  }

  void _showRetry(BuildContext context, String message, VoidCallback onRetry) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text(message.tr()),
          action: SnackBarAction(
            label: AppStrings.retry.tr(),
            onPressed: onRetry,
          ),
        ),
      );
  }
}
