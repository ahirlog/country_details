import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/utils/formatters.dart';
import 'package:country_details/core/widgets/animated_counter.dart';
import 'package:country_details/core/widgets/flag_image.dart';
import 'package:country_details/core/widgets/section_header.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/presentation/regions/region_card.dart';
import 'package:country_details/features/countries/presentation/widgets/country_tile.dart';
import 'package:country_details/features/countries/presentation/widgets/refresh.dart';
import 'package:country_details/features/favorites/application/favorites_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Explore home: search entry, world stats, recents and continents.
class RegionsScreen extends ConsumerWidget {
  const RegionsScreen({super.key});

  static const searchHeroTag = 'search-bar';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final summaries = ref.watch(continentSummariesProvider).value;

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () => refreshCountryData(context, ref),
        child: CustomScrollView(
          slivers: [
            SliverAppBar.large(
              title: Text(l10n.exploreHeadline),
              actions: [
                IconButton(
                  tooltip: l10n.settingsTitle,
                  onPressed: () => context.push(AppRoutes.settings),
                  icon: const Icon(Icons.tune_rounded),
                ),
              ],
            ),
            const SliverToBoxAdapter(child: _SearchPill()),
            const SliverToBoxAdapter(child: _WorldStats()),
            const SliverToBoxAdapter(child: _RecentsStrip()),
            SliverToBoxAdapter(
              child: SectionHeader(title: l10n.continentsHeader),
            ),
            SliverList.builder(
              itemCount: Continent.values.length,
              itemBuilder: (context, index) {
                final continent = Continent.values[index];
                return RegionCard(
                  continent: continent,
                  summary: summaries?[continent],
                ).entrance(context, index: index + 2);
              },
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class _SearchPill extends StatelessWidget {
  const _SearchPill();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Hero(
        tag: RegionsScreen.searchHeroTag,
        child: Material(
          color: scheme.surfaceContainerHighest,
          shape: const StadiumBorder(),
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: () => context.push(AppRoutes.search),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, color: scheme.onSurfaceVariant),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppLocalizations.of(context).searchCountriesHint,
                      style: TextStyle(color: scheme.onSurfaceVariant),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ).entrance(context);
  }
}

class _WorldStats extends ConsumerWidget {
  const _WorldStats();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final world = ref.watch(worldSummaryProvider).value;
    final theme = Theme.of(context);

    Widget stat(String label, num value, String Function(num) format) =>
        Expanded(
          child: Column(
            children: [
              AnimatedCounter(
                value: value,
                format: format,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Row(
            children: [
              stat(
                l10n.statCountries,
                world?.countries ?? 0,
                (v) => v.round().toString(),
              ),
              stat(l10n.statPeople, world?.population ?? 0, Formatters.compact),
              stat(
                l10n.statContinents,
                Continent.values.length,
                (v) => v.round().toString(),
              ),
            ],
          ),
        ),
      ),
    ).entrance(context, index: 1);
  }
}

class _RecentsStrip extends ConsumerWidget {
  const _RecentsStrip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recents = ref.watch(recentCountriesProvider).value ?? const [];
    final l10n = AppLocalizations.of(context);
    return MotionSize(
      alignment: Alignment.topCenter,
      child: recents.isEmpty
          ? const SizedBox(width: double.infinity)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(
                  title: l10n.recentlyViewed,
                  trailing: TextButton(
                    onPressed: () =>
                        ref.read(recentsControllerProvider.notifier).clear(),
                    child: Text(l10n.clear),
                  ),
                ),
                SizedBox(
                  height: 92,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: recents.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) => _RecentChip(
                      country: recents[index],
                    ).entrance(context, index: index),
                  ),
                ),
              ],
            ),
    );
  }
}

class _RecentChip extends StatelessWidget {
  const _RecentChip({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () =>
          context.push(AppRoutes.country(AppRoutes.explore, country.code)),
      child: SizedBox(
        width: 84,
        child: Column(
          children: [
            Hero(
              tag: flagHeroTag(AppRoutes.explore, country.code),
              flightShuttleBuilder: flagFlightShuttle,
              child: FlagImage(
                url: country.flagUrl(size: FlagSize.small),
                emoji: country.flagEmoji,
                width: 72,
                height: 48,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              country.name,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}
