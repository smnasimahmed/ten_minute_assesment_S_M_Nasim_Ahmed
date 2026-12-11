import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../core/debug/fail_switch.dart';
import 'read_store.dart';

class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter(this._readStore, this._failSwitch);

  static const _loadDelay = Duration(seconds: 5);
  static const _saveDelay = Duration(milliseconds: 500);

  final ReadStore _readStore;
  final FailSwitch _failSwitch;
  List<Map<String, dynamic>>? _notices;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final isLoad = options.method == 'GET';
    await Future.delayed(isLoad ? _loadDelay : _saveDelay);
    await _checkConnection(options);

    final notices = _notices ??= await _readAsset();

    if (isLoad) {
      final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
      return _reply({
        'server_time': DateTime.now().toIso8601String(),
        'notices': notices
            .where((notice) => !unreadOnly || !notice['is_read'])
            .toList(),
      });
    }

    final segments = options.uri.pathSegments;
    final isReadAll = segments.last == 'read-all';
    final id = isReadAll ? null : segments[segments.length - 2];
    final targets = notices
        .where(
          (notice) => !notice['is_read'] && (isReadAll || notice['id'] == id),
        )
        .toList();
    for (final notice in targets) {
      notice['is_read'] = true;
    }
    return _reply(
      isReadAll ? {'updated': targets.length} : {'id': id, 'is_read': true},
    );
  }

  Future<void> _checkConnection(RequestOptions options) async {
    final connections = await Connectivity().checkConnectivity();
    final isOffline = connections.contains(ConnectivityResult.none);
    if (_failSwitch.consume() || isOffline) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Unreachable',
      );
    }
  }

  Future<List<Map<String, dynamic>>> _readAsset() async {
    final text = await rootBundle.loadString('assets/mock/notices.json');
    final items = (jsonDecode(text)['notices'] as List)
        .cast<Map<String, dynamic>>();
    final readIds = _readStore.ids;
    for (final item in items) {
      if (readIds.contains(item['id'])) item['is_read'] = true;
    }
    return items;
  }

  ResponseBody _reply(Object data) => ResponseBody.fromString(
    jsonEncode(data),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}
