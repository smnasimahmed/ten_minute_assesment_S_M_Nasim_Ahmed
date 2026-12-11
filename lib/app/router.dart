import 'package:go_router/go_router.dart';

import '../features/notices/presentation/view/notice_view.dart';

final router = GoRouter(
  routes: [GoRoute(path: '/', builder: (_, _) => const NoticeView())],
);
