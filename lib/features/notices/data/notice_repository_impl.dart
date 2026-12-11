import 'dart:developer';

import 'package:dio/dio.dart';

import '../../../core/error/notice_failure.dart';
import '../domain/notice.dart';
import '../domain/notice_repository.dart';
import 'read_store.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._dio, this._readStore);

  final Dio _dio;
  final ReadStore _readStore;

  @override
  Future<List<Notice>> fetchNotices() => _guard(() async {
    final response = await _dio.get<Map<String, dynamic>>('/notices');
    final items = response.data!['notices'] as List;
    return [for (final item in items) Notice.fromJson(item)];
  });

  @override
  Future<void> markRead(String id) => _guard(() async {
    await _dio.post('/notices/$id/read');
    await _readStore.add({id});
  });

  @override
  Future<void> markAllRead(Set<String> ids) => _guard(() async {
    await _dio.post('/notices/read-all');
    await _readStore.add(ids);
  });

  Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (error, stackTrace) {
      log('Notice request failed', error: error, stackTrace: stackTrace);
      throw const NoticeFailure();
    }
  }
}
