import 'dart:math' as math;

import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/utils/formatters.dart';
import 'package:country_details/core/widgets/empty_state.dart';
import 'package:country_details/core/widgets/flag_image.dart';
import 'package:country_details/core/widgets/section_header.dart';
import 'package:country_details/features/compare/application/compare_providers.dart';
import 'package:country_details/features/compare/presentation/country_picker_sheet.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/presentation/widgets/country_tile.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Side-by-side comparison of two countries with animated bars.
class CompareScreen extends ConsumerStatefulWidget {
  const CompareScreen({this.initialCodes = const [], super.key});

  /// From a deep link such as `/compare?c=DEU,FRA`.
  final List<String> initialCodes;

  @override
  ConsumerState<CompareScreen> createState() => _CompareScreenState();
}

class _CompareScreenState extends ConsumerState<CompareScreen> {
  double _swapTurns = 0;

  @override
  void initState() {
    super.initState();
    if (widget.initialCodes.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref
              .read(compareControllerProvider.notifier)
              .setAll(widget.initialCodes);
        }
      });
    }
  }

  Future<void> _pick(int slot) async {
    final code = await showCountryPicker(context);
    if (code != null) {
      ref.read(compareControllerProvider.notifier).setSlot(slot, code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final countries = ref.watch(compareCountriesProvider).value ?? const [];
    final a = countries.elementAtOrNull(0);
    final b = countries.elementAtOrNull(1);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: Text(l10n.compareTitle),
            actions: [
              if (countries.length == 2)
                IconButton(
                  tooltip: l10n.compareSwap,
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    setState(() => _swapTurns += 0.5);
                    ref.read(compareControllerProvider.notifier).swap();
                  },
                  icon: AnimatedRotation(
                    turns: _swapTurns,
                    duration: context.motion(Motion.medium),
                    child: const Icon(Icons.swap_horiz_rounded),
                  ),
                ),
              if (countries.isNotEmpty)
                IconButton(
                  tooltip: l10n.compareClear,
                  onPressed: () =>
                      ref.read(compareControllerProvider.notifier).clear(),
                  icon: const Icon(Icons.delete_sweep_rounded),
                ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _Slot(country: a, onPick: () => _pick(0)),
                  ),
                  const _VersusBadge(),
                  Expanded(
                    child: _Slot(country: b, onPick: () => _pick(1)),
                  ),
                ],
              ),
            ),
          ),
          if (a != null && b != null)
            SliverToBoxAdapter(
              child: _Comparison(
                key: ValueKey('${a.code}-${b.code}'),
                a: a,
                b: b,
              ),
            )
          else
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.compare_arrows_rounded,
                title: l10n.compareTitle,
                message: l10n.compareEmptyMessage,
              ),
            ),
        ],
      ),
    );
  }
}

class _VersusBadge extends StatelessWidget {
  const _VersusBadge();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 40, 8, 0),
      child: CircleAvatar(
        radius: 18,
        backgroundColor: scheme.tertiary,
        child: Text(
          'VS',
          style: TextStyle(
            color: scheme.onTertiary,
            fontWeight: FontWeight.w800,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _Slot extends ConsumerWidget {
  const _Slot({required this.country, required this.onPick});

  final Country? country;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = country;

    return AnimatedSwitcher(
      duration: context.motion(Motion.medium),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.9, end: 1).animate(animation),
          child: child,
        ),
      ),
      child: c == null
          ? Card(
              key: const ValueKey('empty'),
              child: InkWell(
                onTap: onPick,
                child: SizedBox(
                  height: 148,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_circle_outline_rounded,
                        size: 36,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: 8),
                      Text(l10n.comparePick, style: theme.textTheme.labelLarge),
                    ],
                  ),
                ),
              ),
            )
          : Card(
              key: ValueKey(c.code),
              child: InkWell(
                onTap: () =>
                    context.push(AppRoutes.country(AppRoutes.compare, c.code)),
                onLongPress: onPick,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Hero(
                        tag: flagHeroTag(AppRoutes.compare, c.code),
                        flightShuttleBuilder: flagFlightShuttle,
                        child: FlagImage(
                          url: c.flagUrl(),
                          emoji: c.flagEmoji,
                          height: 72,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        c.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                      TextButton(
                        onPressed: () => ref
                            .read(compareControllerProvider.notifier)
                            .remove(c.code),
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.compact,
                        ),
                        child: Text(l10n.compareRemove),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

class _Comparison extends StatelessWidget {
  const _Comparison({required this.a, required this.b, super.key});

  final Country a;
  final Country b;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final metrics = <(String, num, num, String Function(num))>[
      (l10n.populationLabel, a.population, b.population, Formatters.compact),
      (
        l10n.areaLabel,
        a.areaKm2,
        b.areaKm2,
        (v) => l10n.areaValue(Formatters.compact(v)),
      ),
      (
        l10n.densityLabel,
        a.density,
        b.density,
        (v) => l10n.densityValue(Formatters.decimal(v, maxFractionDigits: 1)),
      ),
      (
        l10n.compareBorders,
        a.borders.length,
        b.borders.length,
        (v) => '${v.round()}',
      ),
      (
        l10n.compareLanguages,
        a.languages.length,
        b.languages.length,
        (v) => '${v.round()}',
      ),
      (
        l10n.compareTimezones,
        a.timezones.length,
        b.timezones.length,
        (v) => '${v.round()}',
      ),
    ];
    final facts = <(String, String, String)>[
      (l10n.capitalLabel, a.primaryCapital ?? '—', b.primaryCapital ?? '—'),
      (l10n.subregionLabel, a.subregion, b.subregion),
      (
        l10n.languagesLabel,
        a.languages.map((e) => e.name).join(', '),
        b.languages.map((e) => e.name).join(', '),
      ),
      (
        l10n.currenciesLabel,
        a.currencies.map((e) => e.code).join(', '),
        b.currencies.map((e) => e.code).join(', '),
      ),
      (
        l10n.drivingSideLabel,
        Formatters.capitalize(a.drivingSide),
        Formatters.capitalize(b.drivingSide),
      ),
      (
        l10n.landlockedLabel,
        a.landlocked ? l10n.yes : l10n.no,
        b.landlocked ? l10n.yes : l10n.no,
      ),
      (
        l10n.badgeUnMember,
        a.unMember ? l10n.yes : l10n.no,
        b.unMember ? l10n.yes : l10n.no,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        for (final (i, (label, va, vb, format)) in metrics.indexed)
          _MetricBars(
            label: label,
            a: va,
            b: vb,
            format: format,
          ).entrance(context, index: i),
        SectionHeader(title: l10n.compareFacts),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Column(
              children: [
                for (final (i, (label, va, vb)) in facts.indexed) ...[
                  if (i > 0) const Divider(height: 1),
                  _FactRow(label: label, a: va, b: vb),
                ],
              ],
            ),
          ).entrance(context, index: metrics.length),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

class _MetricBars extends StatelessWidget {
  const _MetricBars({
    required this.label,
    required this.a,
    required this.b,
    required this.format,
  });

  final String label;
  final num a;
  final num b;
  final String Function(num) format;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final maxValue = math.max(a, b).toDouble();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          _Bar(
            value: a,
            fraction: maxValue == 0 ? 0 : a / maxValue,
            winner: a > b,
            color: theme.colorScheme.primary,
            format: format,
          ),
          const SizedBox(height: 6),
          _Bar(
            value: b,
            fraction: maxValue == 0 ? 0 : b / maxValue,
            winner: b > a,
            color: theme.colorScheme.tertiary,
            format: format,
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.value,
    required this.fraction,
    required this.winner,
    required this.color,
    required this.format,
  });

  final num value;
  final double fraction;
  final bool winner;
  final Color color;
  final String Function(num) format;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: fraction),
      duration: context.motion(Motion.extraLong),
      curve: Motion.emphasized,
      builder: (context, t, _) => Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Stack(
                children: [
                  Container(
                    height: 14,
                    color: theme.colorScheme.surfaceContainerHighest,
                  ),
                  FractionallySizedBox(
                    widthFactor: t.clamp(0.02, 1.0),
                    child: Container(
                      height: 14,
                      color: winner ? color : color.withValues(alpha: 0.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 92,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (winner)
                  Icon(Icons.emoji_events_rounded, size: 16, color: color),
                const SizedBox(width: 2),
                Flexible(
                  child: Text(
                    format(value * (fraction == 0 ? 1 : t / fraction)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: winner ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FactRow extends StatelessWidget {
  const _FactRow({required this.label, required this.a, required this.b});

  final String label;
  final String a;
  final String b;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget cell(String v, TextAlign align) => Expanded(
      child: Text(
        v.isEmpty ? '—' : v,
        textAlign: align,
        style: theme.textTheme.bodyMedium,
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              cell(a, TextAlign.start),
              const SizedBox(width: 16),
              cell(b, TextAlign.end),
            ],
          ),
        ],
      ),
    );
  }
}
