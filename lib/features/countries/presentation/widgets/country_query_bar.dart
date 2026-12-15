import 'dart:async';

import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/features/countries/application/country_query_providers.dart';
import 'package:country_details/features/countries/domain/country_query.dart';
import 'package:country_details/features/countries/presentation/widgets/query_labels.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Pinned header: debounced search field, sort button and filter chips.
class CountryQueryHeaderDelegate extends SliverPersistentHeaderDelegate {
  const CountryQueryHeaderDelegate({
    required this.scope,
    this.autofocus = false,
    this.heroTag,
  });

  final String scope;
  final bool autofocus;
  final Object? heroTag;

  static const height = 124.0;

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlaps) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: context.motion(Motion.short),
      decoration: BoxDecoration(
        color: overlaps ? scheme.surfaceContainer : scheme.surface,
        boxShadow: [
          if (overlaps)
            BoxShadow(
              color: scheme.shadow.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      child: CountryQueryBar(
        scope: scope,
        autofocus: autofocus,
        heroTag: heroTag,
      ),
    );
  }

  @override
  bool shouldRebuild(CountryQueryHeaderDelegate oldDelegate) =>
      scope != oldDelegate.scope || autofocus != oldDelegate.autofocus;
}

class CountryQueryBar extends ConsumerStatefulWidget {
  const CountryQueryBar({
    required this.scope,
    this.autofocus = false,
    this.heroTag,
    super.key,
  });

  final String scope;
  final bool autofocus;
  final Object? heroTag;

  static const debounce = Duration(milliseconds: 250);

  @override
  ConsumerState<CountryQueryBar> createState() => _CountryQueryBarState();
}

class _CountryQueryBarState extends ConsumerState<CountryQueryBar> {
  late final TextEditingController _controller = TextEditingController(
    text: ref.read(countryQueryControllerProvider(widget.scope)).text,
  );
  Timer? _debounce;

  CountryQueryController get _query =>
      ref.read(countryQueryControllerProvider(widget.scope).notifier);

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {}); // clear-button visibility
    _debounce?.cancel();
    _debounce = Timer(CountryQueryBar.debounce, () => _query.setText(value));
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    _query.setText('');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(countryQueryControllerProvider(widget.scope));

    Widget field = Material(
      type: MaterialType.transparency,
      child: TextField(
        controller: _controller,
        autofocus: widget.autofocus,
        onChanged: _onChanged,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: l10n.searchCountriesHint,
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: AnimatedScale(
            scale: _controller.text.isEmpty ? 0 : 1,
            duration: context.motion(Motion.short),
            child: IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: _clear,
            ),
          ),
        ),
      ),
    );
    if (widget.heroTag != null) {
      field = Hero(tag: widget.heroTag!, child: field);
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
          child: Row(
            children: [
              Expanded(child: field),
              const SizedBox(width: 4),
              IconButton.filledTonal(
                tooltip: l10n.sortTitle,
                onPressed: () => _showSortSheet(context),
                icon: AnimatedRotation(
                  turns: query.ascending ? 0 : 0.5,
                  duration: context.motion(Motion.medium),
                  child: const Icon(Icons.sort_rounded),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            children: [
              for (final filter in CountryFilter.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(filter.label(l10n)),
                    selected: query.filters.contains(filter),
                    onSelected: (_) {
                      HapticFeedback.selectionClick();
                      _query.toggleFilter(filter);
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showSortSheet(BuildContext context) =>
      showModalBottomSheet<void>(
        context: context,
        builder: (_) => _SortSheet(scope: widget.scope),
      );
}

class _SortSheet extends ConsumerWidget {
  const _SortSheet({required this.scope});

  final String scope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(countryQueryControllerProvider(scope));
    final notifier = ref.read(countryQueryControllerProvider(scope).notifier);
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Text(
              l10n.sortTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          for (final sort in CountrySort.values)
            ListTile(
              leading: Icon(sort.icon),
              title: Text(sort.label(l10n)),
              selected: query.sort == sort,
              selectedTileColor: scheme.secondaryContainer.withValues(
                alpha: 0.5,
              ),
              trailing: query.sort == sort
                  ? AnimatedRotation(
                      turns: query.ascending ? 0 : 0.5,
                      duration: context.motion(Motion.medium),
                      child: const Icon(Icons.arrow_upward_rounded),
                    )
                  : null,
              onTap: () => notifier.setSort(sort),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: SegmentedButton<bool>(
              segments: [
                ButtonSegment(
                  value: true,
                  label: Text(l10n.sortAscending),
                  icon: const Icon(Icons.arrow_upward_rounded),
                ),
                ButtonSegment(
                  value: false,
                  label: Text(l10n.sortDescending),
                  icon: const Icon(Icons.arrow_downward_rounded),
                ),
              ],
              selected: {query.ascending},
              onSelectionChanged: (s) =>
                  notifier.setAscending(ascending: s.first),
            ),
          ),
        ],
      ),
    );
  }
}
