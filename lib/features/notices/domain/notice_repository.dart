import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'notice.dart';

part 'notice_repository.g.dart';

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => throw UnimplementedError();

abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices();
  Future<void> markRead(String id);
  Future<void> markAllRead(Set<String> ids);
}
