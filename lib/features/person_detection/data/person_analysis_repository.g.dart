// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person_analysis_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(PersonAnalysisRepository)
const personAnalysisRepositoryProvider = PersonAnalysisRepositoryProvider._();

final class PersonAnalysisRepositoryProvider
    extends $NotifierProvider<PersonAnalysisRepository, PersonAnalysisState> {
  const PersonAnalysisRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'personAnalysisRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$personAnalysisRepositoryHash();

  @$internal
  @override
  PersonAnalysisRepository create() => PersonAnalysisRepository();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PersonAnalysisState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PersonAnalysisState>(value),
    );
  }
}

String _$personAnalysisRepositoryHash() =>
    r'731e4d08a550b5248a7a3846078446ccb92259b7';

abstract class _$PersonAnalysisRepository
    extends $Notifier<PersonAnalysisState> {
  PersonAnalysisState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<PersonAnalysisState, PersonAnalysisState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PersonAnalysisState, PersonAnalysisState>,
              PersonAnalysisState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
