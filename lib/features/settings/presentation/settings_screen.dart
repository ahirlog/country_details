import 'package:country_details/core/motion/motion.dart';
import 'package:country_details/core/utils/formatters.dart';
import 'package:country_details/core/widgets/error_view.dart';
import 'package:country_details/core/widgets/section_header.dart';
import 'package:country_details/features/countries/application/countries_providers.dart';
import 'package:country_details/features/countries/domain/countries_repository.dart';
import 'package:country_details/features/countries/presentation/widgets/refresh.dart';
import 'package:country_details/features/settings/application/settings_providers.dart';
import 'package:country_details/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final mode = ref.watch(themeModeControllerProvider);
    final snapshot = ref.watch(countriesControllerProvider).value;
    final sync = ref.watch(syncControllerProvider);
    final canRefresh = ref.watch(countriesRepositoryProvider).canRefresh;

    final source = switch (snapshot?.origin) {
      DataOrigin.seed => l10n.dataSourceSeed,
      DataOrigin.cache => l10n.dataSourceCache,
      DataOrigin.remote => l10n.dataSourceRemote,
      null => '…',
    };

    final sections = <Widget>[
      SectionHeader(title: l10n.themeSection),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SegmentedButton<ThemeMode>(
          segments: [
            ButtonSegment(
              value: ThemeMode.system,
              label: Text(l10n.themeSystem),
              icon: const Icon(Icons.brightness_auto_rounded),
            ),
            ButtonSegment(
              value: ThemeMode.light,
              label: Text(l10n.themeLight),
              icon: const Icon(Icons.light_mode_rounded),
            ),
            ButtonSegment(
              value: ThemeMode.dark,
              label: Text(l10n.themeDark),
              icon: const Icon(Icons.dark_mode_rounded),
            ),
          ],
          selected: {mode},
          onSelectionChanged: (s) =>
              ref.read(themeModeControllerProvider.notifier).set(s.first),
        ),
      ),
      SectionHeader(title: l10n.dataSection),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.storage_rounded),
                title: Text(l10n.dataSource),
                subtitle: Text(source),
              ),
              if (snapshot?.updatedAt != null)
                ListTile(
                  leading: const Icon(Icons.update_rounded),
                  title: Text(l10n.dataUpdated),
                  subtitle: Text(Formatters.date(snapshot!.updatedAt!)),
                ),
              if (sync.lastFailure != null)
                ListTile(
                  leading: Icon(
                    Icons.error_outline_rounded,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  title: Text(l10n.failure(sync.lastFailure!)),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!canRefresh)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          l10n.apiKeyMissing,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    FilledButton.tonalIcon(
                      onPressed: !canRefresh || sync.isSyncing
                          ? null
                          : () => refreshCountryData(context, ref),
                      icon: AnimatedSwitcher(
                        duration: context.motion(Motion.short),
                        child: sync.isSyncing
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.sync_rounded),
                      ),
                      label: Text(
                        sync.isSyncing ? l10n.refreshing : l10n.refreshNow,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      SectionHeader(title: l10n.attributionSection),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.public_rounded),
                title: Text(l10n.attributionCountries),
                trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                onTap: () => launchUrl(Uri.parse('https://restcountries.com')),
              ),
              ListTile(
                leading: const Icon(Icons.map_rounded),
                title: Text(l10n.attributionMap),
                trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                onTap: () => launchUrl(
                  Uri.parse('https://www.openstreetmap.org/copyright'),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 32),
    ];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(title: Text(l10n.settingsTitle)),
          SliverList.builder(
            itemCount: sections.length,
            itemBuilder: (context, i) =>
                sections[i].entrance(context, index: i),
          ),
        ],
      ),
    );
  }
}
