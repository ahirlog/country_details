import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/features/compare/application/compare_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Adds/removes a country from the comparison, with feedback when the
/// oldest selection gets replaced.
void toggleCompare(BuildContext context, WidgetRef ref, String code) {
  final result = ref.read(compareControllerProvider.notifier).toggle(code);
  HapticFeedback.selectionClick();
  if (result == CompareToggleResult.replacedOldest) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).compareFull)),
      );
  }
}

class CompareToggle extends ConsumerWidget {
  const CompareToggle({required this.code, super.key});

  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      compareControllerProvider.select((c) => c.contains(code)),
    );
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);
    return IconButton(
      tooltip: selected ? l10n.actionInCompare : l10n.actionAddToCompare,
      onPressed: () => toggleCompare(context, ref, code),
      icon: AnimatedContainer(
        duration: context.motion(Motion.medium),
        curve: Motion.standard,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          Icons.compare_arrows_rounded,
          size: 20,
          color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
