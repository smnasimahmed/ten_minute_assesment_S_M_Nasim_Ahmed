import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/notice.dart';
import '../../domain/notice_filter.dart';

part 'notice_state.freezed.dart';

enum LoadStatus { loading, ready, error }

@freezed
abstract class NoticeState with _$NoticeState {
  const NoticeState._();

  const factory NoticeState({
    @Default(LoadStatus.loading) LoadStatus status,
    @Default(NoticeFilter.all) NoticeFilter filter,
    @Default([]) List<Notice> notices,
    String? openedId,
  }) = _NoticeState;

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  List<Notice> get visibleNotices => notices
      .where((notice) => notice.id == openedId || filter.allows(notice))
      .toList();
}
