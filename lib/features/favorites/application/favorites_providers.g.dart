// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Favourite country codes, newest first, persisted locally.

@ProviderFor(FavoritesController)
final favoritesControllerProvider = FavoritesControllerProvider._();

/// Favourite country codes, newest first, persisted locally.
final class FavoritesControllerProvider
    extends $NotifierProvider<FavoritesController, List<String>> {
  /// Favourite country codes, newest first, persisted locally.
  FavoritesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesControllerHash();

  @$internal
  @override
  FavoritesController create() => FavoritesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$favoritesControllerHash() =>
    r'228316eb43461003436994a1cd39e1bc07e74d8f';

/// Favourite country codes, newest first, persisted locally.

abstract class _$FavoritesController extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Recently opened countries (most recent first, max [maxItems]).

@ProviderFor(RecentsController)
final recentsControllerProvider = RecentsControllerProvider._();

/// Recently opened countries (most recent first, max [maxItems]).
final class RecentsControllerProvider
    extends $NotifierProvider<RecentsController, List<String>> {
  /// Recently opened countries (most recent first, max [maxItems]).
  RecentsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentsControllerHash();

  @$internal
  @override
  RecentsController create() => RecentsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<String>>(value),
    );
  }
}

String _$recentsControllerHash() => r'550f0b2bfc6fa3c5bc528a1e399a6506f1e0bf7e';

/// Recently opened countries (most recent first, max [maxItems]).

abstract class _$RecentsController extends $Notifier<List<String>> {
  List<String> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<List<String>, List<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<String>, List<String>>,
              List<String>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(favoriteCountries)
final favoriteCountriesProvider = FavoriteCountriesProvider._();

final class FavoriteCountriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Country>>,
          List<Country>,
          FutureOr<List<Country>>
        >
    with $FutureModifier<List<Country>>, $FutureProvider<List<Country>> {
  FavoriteCountriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoriteCountriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoriteCountriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Country>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Country>> create(Ref ref) {
    return favoriteCountries(ref);
  }
}

String _$favoriteCountriesHash() => r'8dab32f978e406dd9c54d1c66f3d48b4df541a1e';

@ProviderFor(recentCountries)
final recentCountriesProvider = RecentCountriesProvider._();

final class RecentCountriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Country>>,
          List<Country>,
          FutureOr<List<Country>>
        >
    with $FutureModifier<List<Country>>, $FutureProvider<List<Country>> {
  RecentCountriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'recentCountriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$recentCountriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Country>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Country>> create(Ref ref) {
    return recentCountries(ref);
  }
}

String _$recentCountriesHash() => r'6fbd354613b1d0b205c5a8154cea2e4ffe89471f';
