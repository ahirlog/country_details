import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/widgets/empty_state.dart';
import 'package:country_details/core/widgets/error_view.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/application/country_query_providers.dart';
import 'package:country_details/features/countries/presentation/widgets/country_tile.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';

/// Results for a query scope: skeletons while loading, an animated empty
/// state, or the list. Changing sort/filters replays the staggered
/// entrance; typing doesn't.
class CountryResultsSliver extends ConsumerStatefulWidget {
  const CountryResultsSliver({
    required this.scope,
    required this.branchRoot,
    super.key,
  });

  final String scope;
  final String branchRoot;

  @override
  ConsumerState<CountryResultsSliver> createState() =>
      _CountryResultsSliverState();
}

class _CountryResultsSliverState extends ConsumerState<CountryResultsSliver> {
  final Set<String> _played = {};
  String? _signature;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final async = ref.watch(visibleCountriesProvider(widget.scope));
    final query = ref.watch(countryQueryControllerProvider(widget.scope));

    if (_signature != query.layoutSignature) {
      _signature = query.layoutSignature;
      _played.clear();
    }

    // Keep showing the previous results while a new query computes.
    final countries = async.value;
    if (countries == null) {
      if (async.hasError) {
        return SliverFillRemaining(
          hasScrollBody: false,
          child: ErrorView(
            error: async.error!,
            onRetry: () => ref.invalidate(countriesControllerProvider),
          ),
        );
      }
      return const CountryListSkeleton();
    }

    if (countries.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: EmptyState(
          icon: Icons.travel_explore_rounded,
          title: l10n.noResultsTitle,
          message: l10n.noResultsMessage,
          action: query.hasFilters
              ? TextButton.icon(
                  onPressed: () => ref
                      .read(
                        countryQueryControllerProvider(widget.scope).notifier,
                      )
                      .clearFilters(),
                  icon: const Icon(Icons.filter_alt_off_rounded),
                  label: Text(l10n.clearFilters),
                )
              : null,
        ),
      );
    }

    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: AnimatedSwitcher(
              duration: context.motion(Motion.short),
              child: Text(
                l10n.resultsCount(countries.length),
                key: ValueKey(countries.length),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ),
        SliverList.builder(
          itemCount: countries.length,
          itemBuilder: (context, index) {
            final country = countries[index];
            final key = '$_signature-${country.code}';
            final tile = CountryTile(
              key: ValueKey(key),
              country: country,
              branchRoot: widget.branchRoot,
            );
            // Animate each tile once per layout, and only near the top, so
            // scrolling back never replays animations.
            if (index >= Motion.maxStaggeredItems || !_played.add(key)) {
              return tile;
            }
            return KeyedSubtree(
              key: ValueKey('anim-$key'),
              child: tile.entrance(context, index: index),
            );
          },
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}

/// Placeholder rows shown before data arrives.
class CountryListSkeleton extends StatelessWidget {
  const CountryListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 8,
      itemBuilder: (context, _) => const Skeletonizer.zone(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          child: Card(
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  Bone(width: 64, height: 44, uniRadius: 10),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Bone.text(words: 2),
                        SizedBox(height: 6),
                        Bone.text(words: 3, fontSize: 12),
                      ],
                    ),
                  ),
                  Bone.circle(size: 28),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
