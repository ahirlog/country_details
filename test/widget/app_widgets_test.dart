import 'package:country_details/core/storage/preferences.dart';
import 'package:country_details/features/compare/application/compare_providers.dart';
import 'package:country_details/features/countries/domain/continent.dart';
import 'package:country_details/features/countries/presentation/regions/region_card.dart';
import 'package:country_details/features/countries/presentation/widgets/country_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets('explore shows a card per continent', (tester) async {
    await pumpTestApp(tester);
    expect(find.text('Explore'), findsWidgets);
    final scrollable = find.byType(Scrollable).first;
    for (final continent in Continent.values) {
      await tester.scrollUntilVisible(
        find.text(continent.label),
        200,
        scrollable: scrollable,
      );
      expect(find.text(continent.label), findsWidgets);
    }
    expect(find.byType(RegionCard), findsWidgets);
  });

  testWidgets('region list filters by search text', (tester) async {
    await pumpTestApp(tester, location: '/explore/region/europe');
    expect(find.byType(CountryTile), findsNWidgets(3));
    await tester.enterText(find.byType(TextField), 'fra');
    await tester.pump(const Duration(milliseconds: 300));
    await settle(tester);
    expect(find.byType(CountryTile), findsOneWidget);
    expect(find.text('France'), findsOneWidget);
  });

  testWidgets('global search finds accented names', (tester) async {
    await pumpTestApp(tester, location: '/explore/search');
    await tester.enterText(find.byType(TextField), 'cote');
    await tester.pump(const Duration(milliseconds: 300));
    await settle(tester);
    expect(find.byType(CountryTile), findsOneWidget);
  });

  testWidgets('details renders sections and favorite persists', (tester) async {
    final prefs = await testPrefs();
    await pumpTestApp(
      tester,
      location: '/explore/country/DEU',
      prefs: prefs,
    );
    expect(find.text('Germany'), findsWidgets);

    await tester.tap(find.byTooltip('Add to favorites').first);
    await settle(tester);
    expect(prefs.getStringList(PrefKeys.favorites), ['DEU']);
    expect(find.byTooltip('Remove from favorites'), findsWidgets);

    final scrollable = find.byType(Scrollable).first;
    for (final section in ['Geography', 'People & culture', 'Memberships']) {
      await tester.scrollUntilVisible(
        find.text(section),
        300,
        scrollable: scrollable,
      );
      expect(find.text(section), findsOneWidget);
    }
  });

  testWidgets('favorites shows the empty state', (tester) async {
    await pumpTestApp(tester, location: '/favorites');
    expect(find.text('No favorites yet'), findsOneWidget);
  });

  testWidgets('favorites lists saved countries', (tester) async {
    final prefs = await testPrefs({
      PrefKeys.favorites: ['FRA'],
    });
    await pumpTestApp(tester, location: '/favorites', prefs: prefs);
    expect(find.text('No favorites yet'), findsNothing);
    expect(find.text('France'), findsWidgets);
  });

  testWidgets('compare tray appears once countries are picked',
      (tester) async {
    final container =
        await pumpTestApp(tester, location: '/explore/region/europe');
    expect(find.text('2 countries selected'), findsNothing);

    container.read(compareControllerProvider.notifier)
      ..toggle('DEU')
      ..toggle('FRA');
    await settle(tester);
    expect(find.text('2 countries selected'), findsOneWidget);
  });

  testWidgets('compare screen reads countries from the link', (tester) async {
    await pumpTestApp(tester, location: '/compare?c=DEU,FRA');
    expect(find.text('Germany'), findsWidgets);
    expect(find.text('France'), findsWidgets);
  });
}
