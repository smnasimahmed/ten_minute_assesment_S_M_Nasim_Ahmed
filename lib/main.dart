import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/debug/fail_switch.dart';
import 'features/notices/data/mock_notice_adapter.dart';
import 'features/notices/data/notice_repository_impl.dart';
import 'features/notices/data/read_store.dart';
import 'features/notices/domain/notice_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  final readStore = ReadStore(await SharedPreferences.getInstance());
  final failSwitch = FailSwitch();
  final dio = Dio()
    ..httpClientAdapter = MockNoticeAdapter(readStore, failSwitch);

  runApp(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        failSwitchProvider.overrideWithValue(failSwitch),
        noticeRepositoryProvider.overrideWithValue(
          NoticeRepositoryImpl(dio, readStore),
        ),
      ],
      child: EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('bn')],
        fallbackLocale: const Locale('en'),
        path: 'assets/translations',
        child: const NoticeApp(),
      ),
    ),
  );
}
