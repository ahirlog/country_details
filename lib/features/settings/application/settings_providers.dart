import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/core/storage/preferences.dart';
import 'package:country_details/core/utils/logger.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_providers.freezed.dart';
part 'settings_providers.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() {
    final saved = ref
        .watch(sharedPreferencesProvider)
        .getString(PrefKeys.themeMode);
    return ThemeMode.values.asNameMap()[saved] ?? ThemeMode.system;
  }

  void set(ThemeMode mode) {
    state = mode;
    ref
        .read(sharedPreferencesProvider)
        .setString(PrefKeys.themeMode, mode.name);
  }
}

/// Emits connectivity changes. Optimistically online until told otherwise.
@Riverpod(keepAlive: true)
Stream<bool> isOnline(Ref ref) async* {
  final connectivity = Connectivity();
  bool online(List<ConnectivityResult> r) =>
      r.any((e) => e != ConnectivityResult.none);
  try {
    yield online(await connectivity.checkConnectivity());
  } on Object {
    yield true;
  }
  yield* connectivity.onConnectivityChanged.map(online).distinct();
}

enum RefreshOutcome { updated, throttled, unavailable, failed, busy }

@freezed
abstract class SyncState with _$SyncState {
  const factory SyncState({
    @Default(false) bool isSyncing,
    AppFailure? lastFailure,
  }) = _SyncState;
}

/// Coordinates live refreshes from REST Countries v5.
///
/// Budget-aware: the free plan allows 1,000 requests a month and each sync
/// costs 3, so automatic syncs happen at most weekly and manual ones at
/// most hourly.
@Riverpod(keepAlive: true)
class SyncController extends _$SyncController {
  static const staleAfter = Duration(days: 7);
  static const minManualInterval = Duration(hours: 1);

  @override
  SyncState build() => const SyncState();

  bool get canRefresh => ref.read(countriesRepositoryProvider).canRefresh;

  /// Called once at start-up. Refreshes in the background if live data is
  /// enabled and the local data is older than [staleAfter].
  Future<void> revalidateIfStale() async {
    if (!canRefresh) return;
    final snapshot = await ref.read(countriesControllerProvider.future);
    final updatedAt = snapshot.updatedAt;
    final fresh =
        snapshot.origin != DataOrigin.seed &&
        updatedAt != null &&
        DateTime.now().difference(updatedAt) < staleAfter;
    if (!fresh) await refresh();
  }

  Future<RefreshOutcome> refresh({bool userInitiated = false}) async {
    if (!canRefresh) return RefreshOutcome.unavailable;
    if (state.isSyncing) return RefreshOutcome.busy;

    final current = ref.read(countriesControllerProvider).value;
    final last = current?.updatedAt;
    if (userInitiated &&
        current?.origin != DataOrigin.seed &&
        last != null &&
        DateTime.now().difference(last) < minManualInterval) {
      return RefreshOutcome.throttled;
    }

    state = const SyncState(isSyncing: true);
    try {
      final snapshot = await ref.read(countriesRepositoryProvider).refresh();
      if (!ref.mounted) return RefreshOutcome.updated;
      ref.read(countriesControllerProvider.notifier).replace(snapshot);
      state = const SyncState();
      return RefreshOutcome.updated;
    } on AppFailure catch (failure) {
      AppLogger.w('Live refresh failed', failure);
      if (ref.mounted) state = SyncState(lastFailure: failure);
      return RefreshOutcome.failed;
    }
  }
}
