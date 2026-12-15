import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/features/settings/application/settings_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Slides in below the status bar while the device is offline.
class OfflineBanner extends ConsumerWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final online = ref.watch(isOnlineProvider).value ?? true;
    final scheme = Theme.of(context).colorScheme;
    return MotionSize(
      alignment: Alignment.topCenter,
      child: online
          ? const SizedBox(width: double.infinity)
          : Material(
              color: scheme.inverseSurface,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.wifi_off_rounded,
                        size: 18,
                        color: scheme.onInverseSurface,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context).offlineBanner,
                          style: TextStyle(color: scheme.onInverseSurface),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
