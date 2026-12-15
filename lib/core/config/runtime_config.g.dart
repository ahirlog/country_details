// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'runtime_config.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(runtimeConfig)
final runtimeConfigProvider = RuntimeConfigProvider._();

final class RuntimeConfigProvider
    extends $FunctionalProvider<RuntimeConfig, RuntimeConfig, RuntimeConfig>
    with $Provider<RuntimeConfig> {
  RuntimeConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'runtimeConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$runtimeConfigHash();

  @$internal
  @override
  $ProviderElement<RuntimeConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RuntimeConfig create(Ref ref) {
    return runtimeConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RuntimeConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RuntimeConfig>(value),
    );
  }
}

String _$runtimeConfigHash() => r'008629563df0c755fea3470f97c569298f5193be';
