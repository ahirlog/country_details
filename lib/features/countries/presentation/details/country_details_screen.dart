import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/theme/app_theme.dart';
import 'package:country_details/core/utils/formatters.dart';
import 'package:country_details/core/widgets/animated_counter.dart';
import 'package:country_details/core/widgets/empty_state.dart';
import 'package:country_details/core/widgets/error_view.dart';
import 'package:country_details/core/widgets/favorite_button.dart';
import 'package:country_details/core/widgets/flag_image.dart';
import 'package:country_details/core/widgets/pressable_scale.dart';
import 'package:country_details/core/widgets/section_header.dart';
import 'package:country_details/features/compare/application/compare_providers.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/application/country_theme_provider.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/presentation/widgets/compare_toggle.dart';
import 'package:country_details/features/countries/presentation/widgets/country_tile.dart';
import 'package:country_details/features/favorites/application/favorites_providers.dart';
import 'package:country_details/features/map/presentation/country_map.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Rich country page, themed with colours taken from the country's flag.
class CountryDetailsScreen extends ConsumerStatefulWidget {
  const CountryDetailsScreen({
    required this.code,
    required this.branchRoot,
    super.key,
  });

  final String code;

  /// Tab this page lives in; used for hero tags and neighbour links.
  final String branchRoot;

  @override
  ConsumerState<CountryDetailsScreen> createState() =>
      _CountryDetailsScreenState();
}

class _CountryDetailsScreenState extends ConsumerState<CountryDetailsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(recentsControllerProvider.notifier).add(widget.code);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(countryByCodeProvider(widget.code));
    final l10n = AppLocalizations.of(context);

    return switch (async) {
      AsyncData(value: final country?) => _CountryTheme(
        country: country,
        child: _DetailsView(country: country, branchRoot: widget.branchRoot),
      ),
      AsyncData() => Scaffold(
        appBar: AppBar(),
        body: EmptyState(
          icon: Icons.not_listed_location_rounded,
          title: l10n.countryNotFound,
          message: widget.code,
        ),
      ),
      AsyncError(:final error) => Scaffold(
        appBar: AppBar(),
        body: ErrorView(
          error: error,
          onRetry: () => ref.invalidate(countriesControllerProvider),
        ),
      ),
      _ => const Scaffold(body: Center(child: CircularProgressIndicator())),
    };
  }
}

/// Animates from the app theme into the flag-derived theme.
class _CountryTheme extends ConsumerWidget {
  const _CountryTheme({required this.country, required this.child});

  final Country country;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final base = AppTheme.of(Theme.of(context).brightness);
    final scheme = ref
        .watch(countryColorSchemeProvider(country.code, base.brightness))
        .value;
    return AnimatedTheme(
      duration: context.motion(Motion.extraLong),
      curve: Motion.standard,
      data: scheme == null ? base : AppTheme.withSeed(base, scheme),
      child: child,
    );
  }
}

class _DetailsView extends ConsumerWidget {
  const _DetailsView({required this.country, required this.branchRoot});

  final Country country;
  final String branchRoot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final neighbours =
        ref.watch(borderCountriesProvider(country.code)).value ?? const [];

    final sections = <Widget>[
      _Overview(country: country),
      _QuickStats(country: country),
      _ActionsRow(country: country),
      if (country.center != null) ...[
        SectionHeader(title: l10n.sectionMap),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CountryMapCard(country: country, neighbours: neighbours),
        ),
      ],
      _InfoSection(
        title: l10n.sectionGeography,
        rows: _geographyRows(context, country),
      ),
      _InfoSection(
        title: l10n.sectionPeople,
        rows: _peopleRows(context, country),
      ),
      _InfoSection(
        title: l10n.sectionEconomy,
        rows: _economyRows(context, country),
      ),
      if (country.memberships.isNotEmpty) _Memberships(country: country),
      if (neighbours.isNotEmpty)
        _Neighbours(neighbours: neighbours, branchRoot: branchRoot),
      if (country.flagDescription.isNotEmpty)
        _TextSection(title: l10n.sectionFlag, text: country.flagDescription),
      const SizedBox(height: 32),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _FlagAppBar(country: country, branchRoot: branchRoot),
          SliverList.builder(
            itemCount: sections.length,
            itemBuilder: (context, i) =>
                sections[i].entrance(context, index: i, offsetY: 0.06),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

class _FlagAppBar extends StatelessWidget {
  const _FlagAppBar({required this.country, required this.branchRoot});

  final Country country;
  final String branchRoot;

  static const expandedHeight = 280.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final topPadding = MediaQuery.paddingOf(context).top;
    final canPop = context.canPop();

    return SliverAppBar(
      pinned: true,
      stretch: true,
      expandedHeight: expandedHeight,
      automaticallyImplyLeading: false,
      backgroundColor: scheme.surface,
      leading: canPop
          ? _GlassButton(
              icon: Icons.arrow_back_rounded,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onPressed: () => context.pop(),
            )
          : null,
      actions: [
        Builder(
          // Own context so the share sheet anchors to this button (iPad).
          builder: (buttonContext) => _GlassButton(
            icon: Icons.ios_share_rounded,
            tooltip: AppLocalizations.of(context).actionShare,
            onPressed: () => _share(buttonContext, country),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: _Glass(child: FavoriteButton(code: country.code)),
        ),
      ],
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final minHeight = kToolbarHeight + topPadding;
          final t =
              ((constraints.maxHeight - minHeight) /
                      (expandedHeight + topPadding - minHeight))
                  .clamp(0.0, 1.0);
          final titleColor = Color.lerp(scheme.onSurface, Colors.white, t)!;
          return Stack(
            fit: StackFit.expand,
            children: [
              FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Hero(
                      tag: flagHeroTag(branchRoot, country.code),
                      flightShuttleBuilder: flagFlightShuttle,
                      child: FlagImage(
                        url: country.flagUrl(size: FlagSize.xLarge),
                        lowResUrl: country.flagUrl(size: FlagSize.small),
                        emoji: country.flagEmoji,
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: [0, 0.35, 1],
                          colors: [
                            Color(0x88000000),
                            Color(0x00000000),
                            Color(0xCC000000),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 16 + (1 - t) * (canPop ? 48 : 0),
                right: 120,
                bottom: 12 + t * 8,
                child: Text(
                  country.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: titleColor,
                    fontSize: 20 + 10 * t,
                    shadows: t > 0.3
                        ? const [Shadow(blurRadius: 8, color: Colors.black54)]
                        : null,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Glass extends StatelessWidget {
  const _Glass({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(4),
    child: DecoratedBox(
      decoration: const BoxDecoration(
        color: Color(0x40000000),
        shape: BoxShape.circle,
      ),
      child: IconTheme.merge(
        data: const IconThemeData(color: Colors.white),
        child: child,
      ),
    ),
  );
}

class _GlassButton extends StatelessWidget {
  const _GlassButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => _Glass(
    child: IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
    ),
  );
}

// ---------------------------------------------------------------------------
// Sections
// ---------------------------------------------------------------------------

class _Overview extends StatelessWidget {
  const _Overview({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final description = country.shortDescription ?? country.longDescription;

    Widget badge(String label, IconData icon) => Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      visualDensity: VisualDensity.compact,
      backgroundColor: theme.colorScheme.secondaryContainer,
      side: BorderSide.none,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${country.flagEmoji}  ${country.officialName}',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (description != null) ...[
            const SizedBox(height: 8),
            Text(description, style: theme.textTheme.bodyMedium),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (country.region.isNotEmpty)
                badge(
                  [
                    country.region,
                    if (country.subregion.isNotEmpty) country.subregion,
                  ].join(' › '),
                  Icons.public_rounded,
                ),
              if (country.sovereign)
                badge(l10n.badgeSovereign, Icons.flag_rounded),
              if (country.unMember)
                badge(l10n.badgeUnMember, Icons.groups_rounded),
              if (country.landlocked)
                badge(l10n.badgeLandlocked, Icons.terrain_rounded),
              if (country.isIsland)
                badge(l10n.badgeIsland, Icons.water_rounded),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickStats extends StatelessWidget {
  const _QuickStats({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tiles = [
      (
        Icons.people_alt_rounded,
        l10n.populationLabel,
        country.population,
        Formatters.compact,
      ),
      (
        Icons.square_foot_rounded,
        l10n.areaLabel,
        country.areaKm2,
        (num v) => l10n.areaValue(Formatters.compact(v)),
      ),
      (
        Icons.grid_view_rounded,
        l10n.densityLabel,
        country.density,
        (num v) =>
            l10n.densityValue(Formatters.decimal(v, maxFractionDigits: 1)),
      ),
      (
        Icons.schedule_rounded,
        l10n.timezonesLabel,
        country.timezones.length,
        (num v) => v.round().toString(),
      ),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = (constraints.maxWidth - 12) / 2;
          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final (icon, label, value, format) in tiles)
                SizedBox(
                  width: width,
                  child: _StatTile(
                    icon: icon,
                    label: label,
                    value: value,
                    format: format,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.format,
  });

  final IconData icon;
  final String label;
  final num value;
  final String Function(num) format;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: theme.colorScheme.onPrimaryContainer, size: 20),
            const SizedBox(height: 8),
            AnimatedCounter(
              value: value,
              format: format,
              style: theme.textTheme.titleLarge?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer.withValues(
                  alpha: 0.8,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionsRow extends ConsumerWidget {
  const _ActionsRow({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final comparing = ref.watch(
      compareControllerProvider.select((c) => c.contains(country.code)),
    );
    final links = country.links;

    Widget action(
      IconData icon,
      String label,
      VoidCallback onTap, {
      bool selected = false,
    }) => Padding(
      padding: const EdgeInsets.only(right: 8),
      child: PressableScale(
        child: selected
            ? FilledButton.icon(
                onPressed: onTap,
                icon: Icon(icon, size: 18),
                label: Text(label),
              )
            : FilledButton.tonalIcon(
                onPressed: onTap,
                icon: Icon(icon, size: 18),
                label: Text(label),
              ),
      ),
    );

    return SizedBox(
      height: 64,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 16, 8, 0),
        children: [
          action(
            comparing ? Icons.check_rounded : Icons.compare_arrows_rounded,
            comparing ? l10n.actionInCompare : l10n.actionAddToCompare,
            () => toggleCompare(context, ref, country.code),
            selected: comparing,
          ),
          if (links.wikipedia != null)
            action(
              Icons.menu_book_rounded,
              l10n.actionWikipedia,
              () => _open(links.wikipedia!),
            ),
          if ((links.googleMaps ?? links.openStreetMaps) != null)
            action(
              Icons.map_rounded,
              l10n.actionMaps,
              () => _open((links.googleMaps ?? links.openStreetMaps)!),
            ),
          if (links.official != null)
            action(
              Icons.language_rounded,
              l10n.actionOfficialSite,
              () => _open(links.official!),
            ),
        ],
      ),
    );
  }
}

typedef _Row = ({IconData icon, String label, String value});

List<_Row> _geographyRows(BuildContext context, Country c) {
  final l10n = AppLocalizations.of(context);
  return [
    (
      icon: Icons.location_city_rounded,
      label: l10n.capitalLabel,
      value: c.capitals.map((e) => e.name).join(', '),
    ),
    (
      icon: Icons.public_rounded,
      label: l10n.continentLabel,
      value: c.continents.join(', '),
    ),
    (icon: Icons.map_rounded, label: l10n.subregionLabel, value: c.subregion),
    if (c.center != null)
      (
        icon: Icons.my_location_rounded,
        label: l10n.coordinatesLabel,
        value: Formatters.coordinates(c.center!.lat, c.center!.lng),
      ),
    (
      icon: Icons.square_foot_rounded,
      label: l10n.areaLabel,
      value: l10n.areaValue(Formatters.decimal(c.areaKm2)),
    ),
    (
      icon: Icons.terrain_rounded,
      label: l10n.landlockedLabel,
      value: c.landlocked ? l10n.yes : l10n.no,
    ),
    (
      icon: Icons.schedule_rounded,
      label: l10n.timezonesLabel,
      value: c.timezones.join(', '),
    ),
  ];
}

List<_Row> _peopleRows(BuildContext context, Country c) {
  final l10n = AppLocalizations.of(context);
  return [
    (
      icon: Icons.people_alt_rounded,
      label: l10n.populationLabel,
      value: Formatters.decimal(c.population),
    ),
    (
      icon: Icons.translate_rounded,
      label: l10n.languagesLabel,
      value: c.languages.map((e) => e.name).join(', '),
    ),
    (
      icon: Icons.person_rounded,
      label: l10n.demonymLabel,
      value: c.demonym ?? '',
    ),
    if (c.governmentType != null)
      (
        icon: Icons.account_balance_rounded,
        label: l10n.governmentLabel,
        value: c.governmentType!,
      ),
    (
      icon: Icons.directions_car_rounded,
      label: l10n.drivingSideLabel,
      value: switch (c.drivingSide) {
        'left' => l10n.drivingSideLeft,
        'right' => l10n.drivingSideRight,
        _ => '',
      },
    ),
    (
      icon: Icons.calendar_month_rounded,
      label: l10n.startOfWeekLabel,
      value: Formatters.capitalize(c.startOfWeek),
    ),
  ];
}

List<_Row> _economyRows(BuildContext context, Country c) {
  final l10n = AppLocalizations.of(context);
  return [
    (
      icon: Icons.payments_rounded,
      label: l10n.currenciesLabel,
      value: c.currencies
          .map(
            (e) =>
                '${e.name} (${e.symbol.isEmpty ? e.code : '${e.symbol} · ${e.code}'})',
          )
          .join('\n'),
    ),
    (
      icon: Icons.call_rounded,
      label: l10n.callingCodesLabel,
      value: c.callingCodes.join(', '),
    ),
    (icon: Icons.dns_rounded, label: l10n.tldLabel, value: c.tlds.join(', ')),
    (
      icon: Icons.qr_code_rounded,
      label: l10n.isoCodesLabel,
      value: '${c.alpha2} · ${c.code}',
    ),
  ];
}

class _InfoSection extends StatelessWidget {
  const _InfoSection({required this.title, required this.rows});

  final String title;
  final List<_Row> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Column(
              children: [
                for (final (i, row) in rows.indexed) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      indent: 56,
                      color: theme.colorScheme.outlineVariant,
                    ),
                  ListTile(
                    leading: Icon(row.icon, color: theme.colorScheme.primary),
                    title: Text(
                      row.label,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    subtitle: Text(
                      row.value.trim().isEmpty ? l10n.notAvailable : row.value,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Memberships extends StatelessWidget {
  const _Memberships({required this.country});

  final Country country;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final sorted = country.memberships.toList()
      ..sort((a, b) => a.index.compareTo(b.index));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: AppLocalizations.of(context).sectionMemberships),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in sorted)
                Chip(
                  label: Text(m.label),
                  backgroundColor: scheme.tertiaryContainer,
                  labelStyle: TextStyle(
                    color: scheme.onTertiaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                  side: BorderSide.none,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Neighbours extends StatelessWidget {
  const _Neighbours({required this.neighbours, required this.branchRoot});

  final List<Country> neighbours;
  final String branchRoot;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title:
              '${AppLocalizations.of(context).sectionNeighbours} · ${neighbours.length}',
        ),
        SizedBox(
          height: 132,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: neighbours.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final n = neighbours[i];
              return PressableScale(
                child: SizedBox(
                  width: 120,
                  child: Card(
                    child: InkWell(
                      onTap: () =>
                          context.push(AppRoutes.country(branchRoot, n.code)),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            Hero(
                              tag: flagHeroTag(branchRoot, n.code),
                              flightShuttleBuilder: flagFlightShuttle,
                              child: FlagImage(
                                url: n.flagUrl(size: FlagSize.small),
                                emoji: n.flagEmoji,
                                width: 96,
                                height: 60,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              n.name,
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TextSection extends StatelessWidget {
  const _TextSection({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SectionHeader(title: title),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ),
    ],
  );
}

// ---------------------------------------------------------------------------
// Actions
// ---------------------------------------------------------------------------

Future<void> _open(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

Future<void> _share(BuildContext context, Country c) async {
  final l10n = AppLocalizations.of(context);
  final renderObject = context.findRenderObject();
  final origin = renderObject is RenderBox
      ? renderObject.localToGlobal(Offset.zero) & renderObject.size
      : null;
  final text = l10n.shareText(
    c.name,
    c.officialName,
    c.primaryCapital ?? l10n.notAvailable,
    c.region,
    Formatters.decimal(c.population),
    c.languages.map((e) => e.name).join(', '),
    c.links.wikipedia ?? c.links.googleMaps ?? '',
  );
  await SharePlus.instance.share(
    ShareParams(
      text: text.trim(),
      subject: c.name,
      sharePositionOrigin: origin,
    ),
  );
}
