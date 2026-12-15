import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/widgets/flag_image.dart';
import 'package:country_details/core/widgets/offline_banner.dart';
import 'package:country_details/features/compare/application/compare_providers.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/favorites/application/favorites_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Bottom navigation, offline banner and the floating compare tray.
class AppShell extends ConsumerWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const compareBranch = 2;

  void _goBranch(int index) {
    HapticFeedback.selectionClick();
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final favorites = ref.watch(favoritesControllerProvider).length;
    final compareCount = ref.watch(compareControllerProvider).length;

    return Scaffold(
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(child: navigationShell),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _CompareTray(
            visible:
                compareCount > 0 &&
                navigationShell.currentIndex != compareBranch,
            onOpen: () => _goBranch(compareBranch),
          ),
          NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: _goBranch,
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.explore_outlined),
                selectedIcon: const Icon(Icons.explore_rounded),
                label: l10n.navExplore,
              ),
              NavigationDestination(
                icon: _CountBadge(
                  count: favorites,
                  child: const Icon(Icons.favorite_border_rounded),
                ),
                selectedIcon: _CountBadge(
                  count: favorites,
                  child: const Icon(Icons.favorite_rounded),
                ),
                label: l10n.navFavorites,
              ),
              NavigationDestination(
                icon: _CountBadge(
                  count: compareCount,
                  child: const Icon(Icons.compare_arrows_rounded),
                ),
                label: l10n.navCompare,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count, required this.child});

  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Badge(
      isLabelVisible: count > 0,
      label: AnimatedSwitcher(
        duration: context.motion(Motion.medium),
        transitionBuilder: (child, a) =>
            ScaleTransition(scale: a, child: child),
        child: Text('$count', key: ValueKey(count)),
      ),
      child: child,
    );
  }
}

class _CompareTray extends ConsumerWidget {
  const _CompareTray({required this.visible, required this.onOpen});

  final bool visible;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countries = ref.watch(compareCountriesProvider).value ?? const [];
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    return MotionSize(
      child: !visible
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: Material(
                color: scheme.primaryContainer,
                elevation: 3,
                borderRadius: BorderRadius.circular(18),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
                  child: Row(
                    children: [
                      for (final c in countries) ...[
                        _TrayFlag(country: c),
                        const SizedBox(width: 6),
                      ],
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          l10n.compareSelected(countries.length),
                          style: TextStyle(
                            color: scheme.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      FilledButton(
                        onPressed: countries.isEmpty ? null : onOpen,
                        child: Text(l10n.compareNow),
                      ),
                      IconButton(
                        tooltip: l10n.compareClear,
                        onPressed: () => ref
                            .read(compareControllerProvider.notifier)
                            .clear(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
              ),
            ).entrance(context, offsetY: 0.6),
    );
  }
}

class _TrayFlag extends StatelessWidget {
  const _TrayFlag({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(AppRoutes.compare),
      child: FlagImage(
        url: country.flagUrl(size: FlagSize.small),
        emoji: country.flagEmoji,
        width: 36,
        height: 24,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }
}
