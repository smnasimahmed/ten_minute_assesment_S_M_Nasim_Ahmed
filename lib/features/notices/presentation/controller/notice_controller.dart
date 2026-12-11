import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/notice_failure.dart';
import '../../domain/notice.dart';
import '../../domain/notice_filter.dart';
import '../../domain/notice_repository.dart';
import 'notice_state.dart';

part 'notice_controller.g.dart';

@riverpod
class NoticeController extends _$NoticeController {
  final Set<String> _savingIds = {};

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  NoticeState build() {
    Future.microtask(loadNotices);
    return const NoticeState();
  }

  Future<bool> loadNotices() async {
    if (state.status == LoadStatus.error) {
      state = state.copyWith(status: LoadStatus.loading);
    }
    try {
      final loaded = await _repository.fetchNotices();
      if (!ref.mounted) return true;
      state = state.copyWith(
        status: LoadStatus.ready,
        notices: [
          for (final notice in loaded)
            _savingIds.contains(notice.id)
                ? notice.copyWith(isRead: true)
                : notice,
        ],
      );
      return true;
    } on NoticeFailure {
      if (ref.mounted && state.status != LoadStatus.ready) {
        state = state.copyWith(status: LoadStatus.error);
      }
      return false;
    }
  }

  void selectFilter(NoticeFilter filter) {
    state = state.copyWith(filter: filter, openedId: null);
  }

  Future<bool> toggleNotice(Notice notice) async {
    final isClosing = state.openedId == notice.id;
    state = state.copyWith(openedId: isClosing ? null : notice.id);
    if (isClosing) return true;
    return markAsRead(notice.id);
  }

  Future<bool> markAsRead(String id) {
    final isUnread = state.notices.any(
      (notice) => notice.id == id && !notice.isRead,
    );
    if (!isUnread) return Future.value(true);
    return _save({id}, () => _repository.markRead(id));
  }

  Future<bool> markAllAsRead() {
    final ids = {
      for (final notice in state.notices)
        if (!notice.isRead) notice.id,
    };
    if (ids.isEmpty) return Future.value(true);
    return _save(ids, () => _repository.markAllRead(ids));
  }

  Future<bool> _save(Set<String> ids, Future<void> Function() request) async {
    _savingIds.addAll(ids);
    _setRead(ids, true);
    try {
      await request();
      return true;
    } on NoticeFailure {
      if (ref.mounted) _setRead(ids, false);
      return false;
    } finally {
      _savingIds.removeAll(ids);
    }
  }

  void _setRead(Set<String> ids, bool isRead) {
    state = state.copyWith(
      notices: [
        for (final notice in state.notices)
          ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
      ],
    );
  }
}
