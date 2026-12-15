import 'dart:async';

import 'package:country_details/core/config/runtime_config.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'country_theme_provider.g.dart';

/// A colour scheme derived from the country's flag: the v5 palette when
/// available, otherwise extracted from the flag image. `null` keeps the
/// app theme.
@riverpod
Future<ColorScheme?> countryColorScheme(
  Ref ref,
  String code,
  Brightness brightness,
) async {
  final config = ref.watch(runtimeConfigProvider);
  if (!config.dynamicThemeEnabled) return null;
  final country = await ref.watch(countryByCodeProvider(code).future);
  if (country == null) return null;

  final palette = country.flagPalette;
  final seed = palette?.prominent ?? palette?.dominant;
  if (seed != null) {
    return ColorScheme.fromSeed(seedColor: Color(seed), brightness: brightness);
  }
  try {
    return await ColorScheme.fromImageProvider(
      provider: config.imageFactory(country.flagUrl(size: FlagSize.small)),
      brightness: brightness,
    ).timeout(const Duration(seconds: 5));
  } on Object {
    return null;
  }
}
