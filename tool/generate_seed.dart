// Generates the bundled offline dataset at assets/data/countries.v5.json.
//
// Two sources are supported:
//
// 1. REST Countries v5 (preferred, needs an API key, costs 3 requests):
//      REST_COUNTRIES_API_KEY=xxx dart run tool/generate_seed.dart
//
// 2. The open legacy v3.1 dataset (MPL-2.0, no key needed), converted to the
//    v5 shape so the app only ever parses one format:
//      dart run tool/generate_seed.dart --from-legacy path/to/countriesV3.1.json
//    Source: https://gitlab.com/restcountries/restcountries
//            (src/main/resources/countriesV3.1.json)
//
// The output is a JSON object: {"meta": {...}, "objects": [ <v5 country> ]}.
// ignore_for_file: avoid_print, avoid_dynamic_calls

import 'dart:convert';
import 'dart:io';

const _outPath = 'assets/data/countries.v5.json';
const _schemaVersion = 1;
const _v5Base = 'https://api.restcountries.com/countries/v5';
const _omit =
    'names.translations,leaders,economy,assets,date.academic_year_start,'
    'date.fiscal_year_start,_meta,uuid,postal_code,number_format,units,parent';

Future<void> main(List<String> args) async {
  final legacyIndex = args.indexOf('--from-legacy');
  final List<Map<String, dynamic>> objects;
  final String source;

  if (legacyIndex != -1) {
    final path = args[legacyIndex + 1];
    final raw = jsonDecode(await File(path).readAsString()) as List<dynamic>;
    objects = raw.cast<Map<String, dynamic>>().map(_legacyToV5).toList();
    source = 'legacy-v3.1';
  } else {
    final key = Platform.environment['REST_COUNTRIES_API_KEY'] ?? '';
    if (key.isEmpty) {
      stderr.writeln(
        'Set REST_COUNTRIES_API_KEY or pass --from-legacy <countriesV3.1.json>.',
      );
      exit(64);
    }
    objects = await _fetchV5(key);
    source = 'v5';
  }

  objects.sort(
    (a, b) => (a['names']['common'] as String).compareTo(
      b['names']['common'] as String,
    ),
  );

  final out = {
    'meta': {
      'schema': _schemaVersion,
      'source': source,
      'generated_at': DateTime.now().toUtc().toIso8601String(),
      'count': objects.length,
    },
    'objects': objects,
  };
  await File(_outPath).writeAsString(jsonEncode(out));
  final kb = (await File(_outPath).length()) ~/ 1024;
  print('Wrote ${objects.length} countries ($source) to $_outPath ($kb KB).');
}

Future<List<Map<String, dynamic>>> _fetchV5(String key) async {
  final client = HttpClient();
  final result = <Map<String, dynamic>>[];
  var offset = 0;
  int? total;
  try {
    while (total == null || offset < total) {
      final uri = Uri.parse(
        '$_v5Base?limit=100&offset=$offset&response_fields_omit=$_omit',
      );
      final request = await client.getUrl(uri);
      request.headers.set('Authorization', 'Bearer $key');
      final response = await request.close();
      final body = await response.transform(utf8.decoder).join();
      if (response.statusCode != 200) {
        stderr.writeln('HTTP ${response.statusCode}: $body');
        exit(1);
      }
      final data =
          (jsonDecode(body) as Map<String, dynamic>)['data']
              as Map<String, dynamic>;
      final page = (data['objects'] as List<dynamic>)
          .cast<Map<String, dynamic>>();
      result.addAll(page);
      total = (data['meta'] as Map<String, dynamic>)['total'] as int;
      offset += 100;
      print('Fetched ${result.length}/$total');
      if (page.isEmpty) break;
    }
  } finally {
    client.close();
  }
  return result;
}

// ---------------------------------------------------------------------------
// Legacy v3.1 -> v5 conversion
// ---------------------------------------------------------------------------

Map<String, dynamic> _legacyToV5(Map<String, dynamic> c) {
  final name = c['name'] as Map<String, dynamic>;
  final cca2 = (c['cca2'] as String? ?? '').toLowerCase();
  final cca3 = c['cca3'] as String? ?? '';
  final latlng = (c['latlng'] as List<dynamic>?)?.cast<num>() ?? const [];
  final capitalLatLng =
      ((c['capitalInfo'] as Map<String, dynamic>?)?['latlng'] as List<dynamic>?)
          ?.cast<num>();
  final idd = c['idd'] as Map<String, dynamic>? ?? const {};
  final root = (idd['root'] as String? ?? '').replaceAll('+', '');
  final suffixes =
      (idd['suffixes'] as List<dynamic>?)?.cast<String>() ?? const [];
  final callingCodes = root.isEmpty
      ? <String>[]
      : suffixes.length == 1
      ? ['$root${suffixes.first}']
      : [root];
  final common = name['common'] as String;
  final maps = c['maps'] as Map<String, dynamic>? ?? const {};
  final area = (c['area'] as num?)?.toDouble() ?? 0;

  return {
    'names': {
      'common': common,
      'official': name['official'],
      'native': name['nativeName'] ?? <String, dynamic>{},
      'alternates': c['altSpellings'] ?? <String>[],
    },
    'codes': {
      'alpha_2': c['cca2'],
      'alpha_3': cca3,
      'ccn3': c['ccn3'] ?? '',
      'cioc': c['cioc'] ?? '',
      'fifa': c['fifa'] ?? '',
    },
    'capitals': [
      for (final (i, cap) in ((c['capital'] as List<dynamic>?) ?? []).indexed)
        {
          'name': cap,
          if (i == 0 && capitalLatLng != null && capitalLatLng.length == 2)
            'coordinates': {'lat': capitalLatLng[0], 'lng': capitalLatLng[1]},
          'attributes': {'primary': i == 0},
        },
    ],
    'flag': {
      'emoji': c['flag'] ?? '',
      'url_png': 'https://flags.restcountries.com/v5/w640/$cca2.png',
      'url_svg': 'https://flags.restcountries.com/v5/svg/$cca2.svg',
      'description': (c['flags'] as Map<String, dynamic>?)?['alt'] ?? '',
    },
    'region': c['region'] ?? '',
    'subregion': c['subregion'] ?? '',
    'area': {'kilometers': area, 'miles': area * 0.386102},
    'borders': c['borders'] ?? <String>[],
    'calling_codes': callingCodes,
    'cars': {
      'driving_side': (c['car'] as Map<String, dynamic>?)?['side'] ?? '',
      'signs': (c['car'] as Map<String, dynamic>?)?['signs'] ?? <String>[],
    },
    'classification': {
      'sovereign': c['independent'] ?? false,
      'un_member': c['unMember'] ?? false,
      'iso_status': c['status'] ?? '',
    },
    'continents': c['continents'] ?? <String>[],
    if (latlng.length == 2) 'coordinates': {'lat': latlng[0], 'lng': latlng[1]},
    'currencies': [
      for (final e
          in ((c['currencies'] as Map<String, dynamic>?) ?? {}).entries)
        {
          'code': e.key,
          'name': (e.value as Map<String, dynamic>)['name'] ?? '',
          'symbol': (e.value as Map<String, dynamic>)['symbol'] ?? '',
        },
    ],
    'date': {'start_of_week': c['startOfWeek'] ?? 'monday'},
    'demonyms': c['demonyms'] ?? <String, dynamic>{},
    'landlocked': c['landlocked'] ?? false,
    'languages': [
      for (final e in ((c['languages'] as Map<String, dynamic>?) ?? {}).entries)
        {'iso639_3': e.key, 'name': e.value},
    ],
    'links': {
      'google_maps': maps['googleMaps'] ?? '',
      'open_street_maps': maps['openStreetMaps'] ?? '',
      'wikipedia':
          'https://en.wikipedia.org/wiki/${Uri.encodeComponent(common.replaceAll(' ', '_'))}',
    },
    'memberships': {
      for (final e in _memberships.entries) e.key: e.value.contains(cca3),
      'un': c['unMember'] ?? false,
    },
    'population': c['population'] ?? 0,
    'timezones': c['timezones'] ?? <String>[],
    'tlds': c['tld'] ?? <String>[],
  };
}

const _memberships = <String, Set<String>>{
  'eu': {
    'AUT', 'BEL', 'BGR', 'HRV', 'CYP', 'CZE', 'DNK', 'EST', 'FIN', 'FRA', //
    'DEU', 'GRC', 'HUN', 'IRL', 'ITA', 'LVA', 'LTU', 'LUX', 'MLT', 'NLD',
    'POL', 'PRT', 'ROU', 'SVK', 'SVN', 'ESP', 'SWE',
  },
  'eurozone': {
    'AUT', 'BEL', 'HRV', 'CYP', 'EST', 'FIN', 'FRA', 'DEU', 'GRC', 'IRL', //
    'ITA', 'LVA', 'LTU', 'LUX', 'MLT', 'NLD', 'PRT', 'SVK', 'SVN', 'ESP',
    'BGR',
  },
  'schengen': {
    'AUT', 'BEL', 'BGR', 'HRV', 'CZE', 'DNK', 'EST', 'FIN', 'FRA', 'DEU', //
    'GRC', 'HUN', 'ISL', 'ITA', 'LVA', 'LIE', 'LTU', 'LUX', 'MLT', 'NLD',
    'NOR', 'POL', 'PRT', 'ROU', 'SVK', 'SVN', 'ESP', 'SWE', 'CHE',
  },
  'g7': {'CAN', 'FRA', 'DEU', 'ITA', 'JPN', 'GBR', 'USA'},
  'g20': {
    'ARG', 'AUS', 'BRA', 'CAN', 'CHN', 'FRA', 'DEU', 'IND', 'IDN', 'ITA', //
    'JPN', 'KOR', 'MEX', 'RUS', 'SAU', 'ZAF', 'TUR', 'GBR', 'USA',
  },
  'nato': {
    'ALB', 'BEL', 'BGR', 'CAN', 'HRV', 'CZE', 'DNK', 'EST', 'FIN', 'FRA', //
    'DEU', 'GRC', 'HUN', 'ISL', 'ITA', 'LVA', 'LTU', 'LUX', 'MNE', 'NLD',
    'MKD', 'NOR', 'POL', 'PRT', 'ROU', 'SVK', 'SVN', 'ESP', 'SWE', 'TUR',
    'GBR', 'USA',
  },
  'commonwealth': {
    'ATG', 'AUS', 'BHS', 'BGD', 'BRB', 'BLZ', 'BWA', 'BRN', 'CMR', 'CAN', //
    'CYP', 'DMA', 'SWZ', 'FJI', 'GAB', 'GMB', 'GHA', 'GRD', 'GUY', 'IND',
    'JAM', 'KEN', 'KIR', 'LSO', 'MWI', 'MYS', 'MDV', 'MLT', 'MUS', 'MOZ',
    'NAM', 'NRU', 'NZL', 'NGA', 'PAK', 'PNG', 'RWA', 'KNA', 'LCA', 'VCT',
    'WSM', 'SYC', 'SLE', 'SGP', 'SLB', 'ZAF', 'LKA', 'TGO', 'TON', 'TTO',
    'TUV', 'UGA', 'GBR', 'TZA', 'VUT', 'ZMB',
  },
  'asean': {
    'BRN', 'KHM', 'IDN', 'LAO', 'MYS', 'MMR', 'PHL', 'SGP', 'THA', 'VNM', //
  },
  'brics': {
    'BRA', 'RUS', 'IND', 'CHN', 'ZAF', 'EGY', 'ETH', 'IRN', 'ARE', 'IDN', //
  },
  'opec': {
    'DZA', 'COG', 'GNQ', 'GAB', 'IRN', 'IRQ', 'KWT', 'LBY', 'NGA', 'SAU', //
    'ARE', 'VEN',
  },
  'oecd': {
    'AUS', 'AUT', 'BEL', 'CAN', 'CHL', 'COL', 'CRI', 'CZE', 'DNK', 'EST', //
    'FIN', 'FRA', 'DEU', 'GRC', 'HUN', 'ISL', 'IRL', 'ISR', 'ITA', 'JPN',
    'KOR', 'LVA', 'LTU', 'LUX', 'MEX', 'NLD', 'NZL', 'NOR', 'POL', 'PRT',
    'SVK', 'SVN', 'ESP', 'SWE', 'CHE', 'TUR', 'GBR', 'USA',
  },
};
