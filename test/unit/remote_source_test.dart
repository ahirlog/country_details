import 'dart:convert';
import 'dart:typed_data';

import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/features/countries/data/sources/countries_remote_source.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

/// Serves canned pages and records requested offsets.
class _PagedAdapter implements HttpClientAdapter {
  _PagedAdapter(this.total, {this.status = 200});

  final int total;
  final int status;
  final offsets = <int>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (status != 200) {
      return ResponseBody.fromString(
        jsonEncode({
          'errors': [
            {'message': 'nope', 'code': 'x'},
          ],
        }),
        status,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    final offset = int.parse(options.uri.queryParameters['offset']!);
    final limit = int.parse(options.uri.queryParameters['limit']!);
    offsets.add(offset);
    final count = (total - offset).clamp(0, limit);
    final objects = [
      for (var i = 0; i < count; i++) {'id': offset + i},
    ];
    return ResponseBody.fromString(
      jsonEncode({
        'data': {
          'objects': objects,
          'meta': {'total': total},
        },
      }),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('pages through all countries 100 at a time', () async {
    final adapter = _PagedAdapter(250);
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
      ..httpClientAdapter = adapter;
    final all = await DioCountriesRemoteSource(dio).fetchAll();
    expect(all, hasLength(250));
    expect(adapter.offsets, [0, 100, 200]);
  });

  test('maps HTTP errors to AppFailure', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
      ..httpClientAdapter = _PagedAdapter(0, status: 401);
    await expectLater(
      DioCountriesRemoteSource(dio).fetchAll(),
      throwsA(isA<UnauthorizedFailure>()),
    );
  });
}
