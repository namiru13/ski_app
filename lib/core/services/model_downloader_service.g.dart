// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'model_downloader_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// モデルファイルのダウンロード・キャッシュ管理サービス

@ProviderFor(modelDownloaderService)
const modelDownloaderServiceProvider = ModelDownloaderServiceProvider._();

/// モデルファイルのダウンロード・キャッシュ管理サービス

final class ModelDownloaderServiceProvider
    extends
        $FunctionalProvider<
          ModelDownloaderService,
          ModelDownloaderService,
          ModelDownloaderService
        >
    with $Provider<ModelDownloaderService> {
  /// モデルファイルのダウンロード・キャッシュ管理サービス
  const ModelDownloaderServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'modelDownloaderServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$modelDownloaderServiceHash();

  @$internal
  @override
  $ProviderElement<ModelDownloaderService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ModelDownloaderService create(Ref ref) {
    return modelDownloaderService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ModelDownloaderService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ModelDownloaderService>(value),
    );
  }
}

String _$modelDownloaderServiceHash() =>
    r'258cc76455d4d3cea0f647b2066c010b62391dd1';
