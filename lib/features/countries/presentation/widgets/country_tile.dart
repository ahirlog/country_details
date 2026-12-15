import 'package:country_details/app/router/app_routes.dart';
import 'package:country_details/core/utils/formatters.dart';
import 'package:country_details/core/widgets/favorite_button.dart';
import 'package:country_details/core/widgets/flag_image.dart';
import 'package:country_details/core/widgets/pressable_scale.dart';
import 'package:country_details/features/countries/domain/country.dart';
import 'package:country_details/features/countries/presentation/widgets/compare_toggle.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

String flagHeroTag(String branchRoot, String code) => 'flag-$branchRoot-$code';

/// List row for a country: flag, name, capital, population and quick
/// favourite/compare actions.
class CountryTile extends StatelessWidget {
  const CountryTile({
    required this.country,
    required this.branchRoot,
    this.onTap,
    this.showActions = true,
    super.key,
  });

  final Country country;
  final String branchRoot;
  final VoidCallback? onTap;
  final bool showActions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitle = [
      ?country.primaryCapital,
      if (country.subregion.isNotEmpty) country.subregion,
    ].join(' · ');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: PressableScale(
        child: Card(
          child: InkWell(
            onTap:
                onTap ??
                () => context.push(AppRoutes.country(branchRoot, country.code)),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
              child: Row(
                children: [
                  Hero(
                    tag: flagHeroTag(branchRoot, country.code),
                    flightShuttleBuilder: flagFlightShuttle,
                    child: FlagImage(
                      url: country.flagUrl(size: FlagSize.small),
                      emoji: country.flagEmoji,
                      width: 64,
                      height: 44,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          country.name,
                          style: theme.textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (subtitle.isNotEmpty)
                          Text(
                            subtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        const SizedBox(height: 2),
                        Row(
                          children: [
                            Icon(
                              Icons.people_alt_rounded,
                              size: 14,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              Formatters.compact(country.population),
                              style: theme.textTheme.labelMedium,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (showActions) ...[
                    CompareToggle(code: country.code),
                    FavoriteButton(code: country.code),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
