// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VideoFeedController)
const videoFeedControllerProvider = VideoFeedControllerProvider._();

final class VideoFeedControllerProvider
    extends $StreamNotifierProvider<VideoFeedController, List<VideoModel>> {
  const VideoFeedControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoFeedControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoFeedControllerHash();

  @$internal
  @override
  VideoFeedController create() => VideoFeedController();
}

String _$videoFeedControllerHash() =>
    r'f64280907ac7cc761e49875336e9abd55a28eaa6';

abstract class _$VideoFeedController extends $StreamNotifier<List<VideoModel>> {
  Stream<List<VideoModel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<List<VideoModel>>, List<VideoModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<VideoModel>>, List<VideoModel>>,
              AsyncValue<List<VideoModel>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(VideoUploadController)
const videoUploadControllerProvider = VideoUploadControllerProvider._();

final class VideoUploadControllerProvider
    extends $AsyncNotifierProvider<VideoUploadController, void> {
  const VideoUploadControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'videoUploadControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$videoUploadControllerHash();

  @$internal
  @override
  VideoUploadController create() => VideoUploadController();
}

String _$videoUploadControllerHash() =>
    r'f72d32e9a630cfdba0c357c0bd102a83b4e78999';

abstract class _$VideoUploadController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
