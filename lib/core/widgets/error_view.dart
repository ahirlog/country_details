import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

extension FailureMessage on AppLocalizations {
  String failure(Object error) => switch (mapError(error)) {
    NetworkFailure() => errorNetwork,
    TimeoutFailure() => errorTimeout,
    UnauthorizedFailure() => errorUnauthorized,
    RateLimitedFailure() => errorRateLimited,
    ServerFailure() => errorServer,
    ParseFailure() => errorParse,
    CacheFailure() => errorCache,
    MissingApiKeyFailure() => errorMissingKey,
  };
}

/// Full-area error with a retry button. The icon shakes once on appear.
class ErrorView extends StatelessWidget {
  const ErrorView({required this.error, this.onRetry, super.key});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    Widget icon = Icon(Icons.cloud_off_rounded, size: 64, color: scheme.error);
    if (!context.reduceMotion) {
      icon = icon.animate().shake(hz: 4, duration: Motion.long);
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(height: 16),
            Text(
              l10n.failure(error),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(l10n.retry),
              ),
            ],
          ],
        ),
      ).entrance(context),
    );
  }
}
