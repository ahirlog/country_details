// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'country_theme_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A colour scheme derived from the country's flag: the v5 palette when
/// available, otherwise extracted from the flag image. `null` keeps the
/// app theme.

@ProviderFor(countryColorScheme)
final countryColorSchemeProvider = CountryColorSchemeFamily._();

/// A colour scheme derived from the country's flag: the v5 palette when
/// available, otherwise extracted from the flag image. `null` keeps the
/// app theme.

final class CountryColorSchemeProvider
    extends
        $FunctionalProvider<
          AsyncValue<ColorScheme?>,
          ColorScheme?,
          FutureOr<ColorScheme?>
        >
    with $FutureModifier<ColorScheme?>, $FutureProvider<ColorScheme?> {
  /// A colour scheme derived from the country's flag: the v5 palette when
  /// available, otherwise extracted from the flag image. `null` keeps the
  /// app theme.
  CountryColorSchemeProvider._({
    required CountryColorSchemeFamily super.from,
    required (String, Brightness) super.argument,
  }) : super(
         retry: null,
         name: r'countryColorSchemeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$countryColorSchemeHash();

  @override
  String toString() {
    return r'countryColorSchemeProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<ColorScheme?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ColorScheme?> create(Ref ref) {
    final argument = this.argument as (String, Brightness);
    return countryColorScheme(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is CountryColorSchemeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$countryColorSchemeHash() =>
    r'18e6c955adec24b414c15d12f8ce537cbc6417b5';

/// A colour scheme derived from the country's flag: the v5 palette when
/// available, otherwise extracted from the flag image. `null` keeps the
/// app theme.

final class CountryColorSchemeFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<ColorScheme?>,
          (String, Brightness)
        > {
  CountryColorSchemeFamily._()
    : super(
        retry: null,
        name: r'countryColorSchemeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// A colour scheme derived from the country's flag: the v5 palette when
  /// available, otherwise extracted from the flag image. `null` keeps the
  /// app theme.

  CountryColorSchemeProvider call(String code, Brightness brightness) =>
      CountryColorSchemeProvider._(argument: (code, brightness), from: this);

  @override
  String toString() => r'countryColorSchemeProvider';
}
