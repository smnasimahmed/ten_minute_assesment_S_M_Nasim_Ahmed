import 'notice.dart';

enum NoticeFilter {
  all,
  unread,
  exams,
  classes;

  bool allows(Notice notice) => switch (this) {
    all => true,
    unread => !notice.isRead,
    exams || classes => notice.category == name,
  };
}
