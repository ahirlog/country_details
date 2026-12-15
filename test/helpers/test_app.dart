import 'dart:async';
import 'dart:typed_data';

import 'package:country_details/app/router/app_router.dart';
import 'package:country_details/core/config/runtime_config.dart';
import 'package:country_details/core/storage/preferences.dart';
import 'package:country_details/core/theme/app_theme.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:country_details/features/settings/application/settings_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes.dart';

/// 1×1 transparent PNG so image widgets never hit the network in tests.
final transparentPng = Uint8List.fromList(const [
  0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D, //
  0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
  0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
  0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
  0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
  0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
]);

final testRuntimeConfig = RuntimeConfig(
  imageFactory: (_) => MemoryImage(transparentPng),
  mapTilesEnabled: false,
  dynamicThemeEnabled: false,
);

Future<SharedPreferences> testPrefs([Map<String, Object> values = const {}]) {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

/// Pumps the real router + screens with side effects stubbed out and
/// animations disabled.
Future<ProviderContainer> pumpTestApp(
  WidgetTester tester, {
  String location = '/explore',
  CountriesRepository? repository,
  SharedPreferences? prefs,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);

  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs ?? await testPrefs()),
      countriesRepositoryProvider.overrideWithValue(
        repository ?? FakeCountriesRepository(),
      ),
      runtimeConfigProvider.overrideWithValue(testRuntimeConfig),
      isOnlineProvider.overrideWith((ref) => Stream.value(true)),
    ],
  );
  addTearDown(container.dispose);
  final router = buildRouter(initialLocation: location);
  addTearDown(router.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: AppTheme.of(Brightness.light),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
      ),
    ),
  );
  await settle(tester);
  return container;
}

/// pumpAndSettle with a cap, for screens that keep a progress indicator.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
