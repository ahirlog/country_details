import 'package:country_details/core/widgets/error_view.dart';
import 'package:country_details/features/settings/application/settings_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pull-to-refresh / "Refresh now" handler with user feedback.
Future<void> refreshCountryData(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = AppLocalizations.of(context);
  final outcome = await ref
      .read(syncControllerProvider.notifier)
      .refresh(userInitiated: true);
  final message = switch (outcome) {
    RefreshOutcome.updated => l10n.refreshSuccess,
    RefreshOutcome.throttled => l10n.refreshThrottled,
    RefreshOutcome.unavailable => l10n.apiKeyMissing,
    RefreshOutcome.busy => null,
    RefreshOutcome.failed => l10n.failure(
      ref.read(syncControllerProvider).lastFailure ?? Exception(),
    ),
  };
  if (message == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
