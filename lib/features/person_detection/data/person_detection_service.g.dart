// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person_detection_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(personDetectionService)
const personDetectionServiceProvider = PersonDetectionServiceProvider._();

final class PersonDetectionServiceProvider
    extends
        $FunctionalProvider<
          PersonDetectionService,
          PersonDetectionService,
          PersonDetectionService
        >
    with $Provider<PersonDetectionService> {
  const PersonDetectionServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'personDetectionServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$personDetectionServiceHash();

  @$internal
  @override
  $ProviderElement<PersonDetectionService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PersonDetectionService create(Ref ref) {
    return personDetectionService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PersonDetectionService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PersonDetectionService>(value),
    );
  }
}

String _$personDetectionServiceHash() =>
    r'7e87ce0391bfda2c800c9c35deba513285785ec9';
