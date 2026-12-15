import 'package:country_details/core/error/app_failure.dart';
import 'package:dio/dio.dart';

/// REST Countries v5 client.
abstract interface class CountriesRemoteSource {
  /// Every country as raw v5 JSON objects.
  Future<List<Map<String, dynamic>>> fetchAll();
}

class DioCountriesRemoteSource implements CountriesRemoteSource {
  DioCountriesRemoteSource(this._dio);

  final Dio _dio;

  /// Free-plan maximum page size.
  static const pageSize = 100;

  /// Heavy branches the app doesn't use.
  static const omittedFields =
      'names.translations,leaders,economy,assets,'
      'date.academic_year_start,date.fiscal_year_start,_meta,uuid,'
      'postal_code,number_format,units,parent';

  @override
  Future<List<Map<String, dynamic>>> fetchAll() async {
    final all = <Map<String, dynamic>>[];
    var offset = 0;
    int? total;
    try {
      // ~250 countries → 3 requests.
      while (total == null || offset < total) {
        final response = await _dio.get<Map<String, dynamic>>(
          '',
          queryParameters: {
            'limit': pageSize,
            'offset': offset,
            'response_fields_omit': omittedFields,
          },
        );
        final (objects, pageTotal) = _readPage(response.data);
        all.addAll(objects);
        total = pageTotal;
        offset += pageSize;
        if (objects.isEmpty) break;
      }
    } on Object catch (e) {
      throw mapError(e);
    }
    return all;
  }

  (List<Map<String, dynamic>>, int) _readPage(Map<String, dynamic>? body) {
    final data = body?['data'];
    if (data is! Map<String, dynamic>) {
      final errors = body?['errors'];
      throw ServerFailure(cause: errors ?? 'Unexpected response');
    }
    final objects = (data['objects'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>();
    final meta = data['meta'] as Map<String, dynamic>? ?? const {};
    final total = (meta['total'] as num?)?.toInt() ?? objects.length;
    return (objects, total);
  }
}
