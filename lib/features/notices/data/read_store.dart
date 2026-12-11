import 'package:shared_preferences/shared_preferences.dart';

class ReadStore {
  ReadStore(this._preferences);

  static const _key = 'read_notice_ids';
  final SharedPreferences _preferences;

  Set<String> get ids => {...?_preferences.getStringList(_key)};

  Future<void> add(Set<String> newIds) async {
    final saved = await _preferences.setStringList(_key, [
      ...ids.union(newIds),
    ]);
    if (!saved) throw StateError('Read state was not saved');
  }
}
