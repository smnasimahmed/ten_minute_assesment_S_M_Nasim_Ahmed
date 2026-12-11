// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticeController)
final noticeControllerProvider = NoticeControllerProvider._();

final class NoticeControllerProvider
    extends $NotifierProvider<NoticeController, NoticeState> {
  NoticeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeControllerHash();

  @$internal
  @override
  NoticeController create() => NoticeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeState>(value),
    );
  }
}

String _$noticeControllerHash() => r'5e13c79c49723d58442c776285e66ba681bde0aa';

abstract class _$NoticeController extends $Notifier<NoticeState> {
  NoticeState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticeState, NoticeState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticeState, NoticeState>,
              NoticeState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
