import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/widgets/empty_state.dart';
import 'package:country_details/core/widgets/section_header.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/presentation/widgets/country_tile.dart';
import 'package:country_details/features/favorites/application/favorites_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Favourites with animated insert/remove and undo, plus recent history.
class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  final _listKey = GlobalKey<SliverAnimatedListState>();
  List<Country>? _items;

  /// Mirrors provider changes into the animated list.
  void _sync(List<Country> next) {
    final current = _items;
    if (current == null) return;
    final list = _listKey.currentState;
    final nextCodes = next.map((c) => c.code).toSet();

    for (var i = current.length - 1; i >= 0; i--) {
      if (nextCodes.contains(current[i].code)) continue;
      final removed = current.removeAt(i);
      list?.removeItem(
        i,
        (context, animation) => _RemovedTile(
          animation: animation,
          child: CountryTile(country: removed, branchRoot: AppRoutes.favorites),
        ),
        duration: context.motion(Motion.medium),
      );
      _offerUndo(removed, i);
    }
    final currentCodes = current.map((c) => c.code).toSet();
    for (var i = 0; i < next.length; i++) {
      if (currentCodes.contains(next[i].code)) continue;
      current.insert(i, next[i]);
      list?.insertItem(i, duration: context.motion(Motion.medium));
    }
  }

  void _offerUndo(Country country, int index) {
    // Only when this tab is visible and nothing is pushed on top of it.
    if (!(ModalRoute.of(context)?.isCurrent ?? false) ||
        !TickerMode.valuesOf(context).enabled) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.removedFromFavorites(country.name)),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () => ref
                .read(favoritesControllerProvider.notifier)
                .restore(country.code, index),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ref.listen(favoriteCountriesProvider, (_, next) {
      if (next.value case final list?) _sync(list);
    });
    final favorites = ref.watch(favoriteCountriesProvider).value;
    final recents = ref.watch(recentCountriesProvider).value ?? const [];
    if (favorites != null) _items ??= [...favorites];
    final items = _items;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(title: Text(l10n.favoritesTitle)),
          if (items == null)
            const SliverToBoxAdapter(child: LinearProgressIndicator())
          else if (items.isEmpty && recents.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.favorite_rounded,
                title: l10n.favoritesEmptyTitle,
                message: l10n.favoritesEmptyMessage,
              ),
            )
          else ...[
            if (items.isEmpty)
              SliverToBoxAdapter(
                child: EmptyState(
                  icon: Icons.favorite_rounded,
                  title: l10n.favoritesEmptyTitle,
                  message: l10n.favoritesEmptyMessage,
                ),
              ),
            SliverAnimatedList(
              key: _listKey,
              initialItemCount: items.length,
              itemBuilder: (context, index, animation) => _RemovedTile(
                animation: animation,
                child: CountryTile(
                  country: items[index],
                  branchRoot: AppRoutes.favorites,
                ),
              ),
            ),
            if (recents.isNotEmpty) ...[
              SliverToBoxAdapter(
                child: SectionHeader(
                  title: l10n.recentlyViewed,
                  trailing: TextButton(
                    onPressed: () =>
                        ref.read(recentsControllerProvider.notifier).clear(),
                    child: Text(l10n.clear),
                  ),
                ),
              ),
              SliverList.builder(
                itemCount: recents.length,
                itemBuilder: (context, i) => CountryTile(
                  key: ValueKey('recent-${recents[i].code}'),
                  country: recents[i],
                  branchRoot: AppRoutes.favorites,
                  showActions: false,
                ).entrance(context, index: i),
              ),
            ],
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ],
      ),
    );
  }
}

class _RemovedTile extends StatelessWidget {
  const _RemovedTile({required this.animation, required this.child});

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final curved = CurvedAnimation(parent: animation, curve: Motion.standard);
    return SizeTransition(
      sizeFactor: curved,
      child: FadeTransition(opacity: curved, child: child),
    );
  }
}
