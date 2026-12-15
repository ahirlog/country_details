# Country Details

Explore every country in the world: browse by continent, search, sort and filter, save favorites, compare two countries side by side and view them on a map. The app works fully offline and refreshes its data from [REST Countries](https://restcountries.com) when an API key is configured.

<p align="center">
  <a href="docs/demo.mp4"><img src="docs/demo.gif" alt="App demo: explore, search, country details, map, compare, favorites and dark mode" width="300"></a>
  <br>
  <sub>Click the preview for the full-quality video (<code>docs/demo.mp4</code>).</sub>
</p>

| Explore | Search & filter | Details | Map |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/explore.png" width="200"> | <img src="docs/screenshots/search.png" width="200"> | <img src="docs/screenshots/details.png" width="200"> | <img src="docs/screenshots/map.png" width="200"> |

| Region | Compare | Dark mode |
|:---:|:---:|:---:|
| <img src="docs/screenshots/region.png" width="200"> | <img src="docs/screenshots/compare.png" width="200"> | <img src="docs/screenshots/dark.png" width="200"> |

## Features

- **Explore by continent:** parallax region cards with live country and population counts, plus a recently viewed strip.
- **Search, sort and filter:** accent-insensitive search across names, capitals and codes (`cote` finds Côte d'Ivoire). Sort by name, population, area or density. Filter by landlocked, island, sovereign, UN, EU, G20, NATO and Commonwealth.
- **Country details:** each page takes its colour palette from the country's flag. It shows key stats, geography, people, economy, codes, memberships, neighbouring countries and the flag's description, with share, Wikipedia and Maps actions.
- **In-app map:** OpenStreetMap card that flies to the country, expanding to a full-screen map with neighbour labels.
- **Favorites and recents:** saved on the device, with undo on removal.
- **Compare:** pick two countries from any list or the tray to see animated stat bars that highlight the winner, plus a facts table.
- **Offline-first:** a bundled dataset of 250 countries means the first launch needs no network. Live data is cached when available.
- **Polished motion:** shared-axis and fade-through transitions, hero flags, staggered entrances and haptics. All animation turns off when the OS "remove animations" setting is on.
- **Light, dark and system themes**, with an offline banner and localized strings.

## Architecture

Feature-first layout with a clear split between data, domain, application (state) and presentation:

```
lib/
  main.dart, bootstrap.dart     app start-up, error handlers, ProviderScope
  app/                          MaterialApp.router, go_router config, shell (nav bar, compare tray)
  core/                         config, network (Dio), errors, theme, motion, shared widgets
  l10n/                         ARB strings + generated localizations
  features/
    countries/  data (DTOs, mappers, sources, repository) · domain · application · presentation
    favorites/  application · presentation
    compare/    application · presentation
    map/        presentation
    settings/   application · presentation
    splash/     presentation
tool/generate_seed.dart         builds the bundled dataset
```

- **State:** Riverpod 3 with code generation (`@riverpod`). Notifiers own the logic. Presentation code depends only on the abstract `CountriesRepository`.
- **Models:** freezed + json_serializable DTOs mirror the REST Countries v5 schema. A mapper turns them into the domain `Country`.
- **Errors:** a sealed `AppFailure` (network, timeout, unauthorized, rate-limited, server, parse, cache). Only transient failures are retried. Client errors (4xx) are never retried.
- **Routing:** go_router with a `StatefulShellRoute` (Explore, Favorites, Compare). Each tab keeps its own stack. Country details are deep-linkable by ISO alpha-3 code, for example `/explore/country/DEU` or `/compare?c=DEU,FRA`.

### Data flow

```
first launch ──► bundled seed (assets/data/countries.v5.json)
later launches ─► on-device cache ──(missing/invalid)──► bundled seed
with API key ───► stale after 7 days or pull-to-refresh ──► REST Countries v5 ──► cache
```

Without a key the app never calls the API. A failed refresh keeps the existing data and shows a short message.

## Getting started

Requirements: Flutter 3.35+ (Dart 3.9+).

```bash
flutter pub get
dart run build_runner build -d   # generate Riverpod, freezed and JSON code
flutter run
```

### Optional: live data

1. Create a free API key at [restcountries.com](https://restcountries.com).
2. Copy `config/env.example.json` to `config/env.json` and add the key. This file is gitignored.
3. Run with the key:

   ```bash
   flutter run --dart-define-from-file=config/env.json
   ```

The free plan allows 1,000 requests a month, shared by every install. A full refresh costs 3 requests, and the app limits manual refreshes to one an hour.

> **Note:** a key compiled into a client app can be extracted. For a public release, put the API behind your own backend or use a paid plan.

### Regenerating the bundled dataset

```bash
# From REST Countries v5 (3 requests)
REST_COUNTRIES_API_KEY=your_key dart run tool/generate_seed.dart

# Or from the open legacy dataset (no key)
dart run tool/generate_seed.dart --from-legacy path/to/countriesV3.1.json
```

## Development

```bash
dart format .
flutter analyze
flutter test
```

Tests cover the DTO mapping, search ranking, payload parsing, repository caching, error mapping, retry policy, every controller (favorites, recents, compare, query, sync, theme) and widget flows (explore, search, details, favorites, compare).

## Tech stack

flutter_riverpod 3 · riverpod_generator · go_router · freezed · json_serializable · dio · shared_preferences · path_provider · flutter_animate · animations · skeletonizer · flutter_map · connectivity_plus · cached_network_image · share_plus · url_launcher · intl · flutter_native_splash

## Credits

- Country data: [REST Countries](https://restcountries.com). The bundled dataset was converted from the open REST Countries v3.1 data (MPL-2.0).
- Flags: REST Countries flag CDN.
- Map tiles: © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors.
- Font: Poppins (SIL Open Font License, see `assets/fonts/OFL.txt`).
