import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'fail_switch.g.dart';

@Riverpod(keepAlive: true)
FailSwitch failSwitch(Ref ref) => FailSwitch();

class FailSwitch {
  bool _isArmed = false;

  void failNextRequest() => _isArmed = true;

  bool consume() {
    final shouldFail = _isArmed;
    _isArmed = false;
    return shouldFail;
  }
}
