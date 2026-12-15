import 'package:country_details/app/app.dart';
import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/core/storage/preferences.dart';
import 'package:country_details/core/utils/logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    AppLogger.e('Flutter error', details.exception, details.stack);
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.e('Uncaught error', error, stack);
    return true;
  };

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      observers: [if (kDebugMode) const _LoggingObserver()],
      retry: retryPolicy,
      child: const CountryDetailsApp(),
    ),
  );
}

/// Riverpod 3 retries failing providers automatically. Only retry transient
/// failures (network, timeouts, 429, 5xx): retrying a 4xx would burn the
/// REST Countries failed-request budget.
Duration? retryPolicy(int retryCount, Object error) {
  if (retryCount >= 3) return null;
  if (error is! AppFailure || !error.isTransient) return null;
  return Duration(milliseconds: 500 * (1 << retryCount));
}

final class _LoggingObserver extends ProviderObserver {
  const _LoggingObserver();

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    AppLogger.w('${context.provider.name ?? context.provider} failed', error);
  }
}
