import 'dart:async';

import 'package:country_details/core/config/env.dart';
import 'package:country_details/core/error/app_failure.dart';
import 'package:country_details/core/utils/logger.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Builds the Dio client used for REST Countries v5.
Dio buildDio({String apiKey = Env.restCountriesApiKey}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Env.restCountriesBaseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 20),
      headers: {
        'Accept': 'application/json',
        if (apiKey.isNotEmpty) 'Authorization': 'Bearer $apiKey',
      },
    ),
  );
  dio.interceptors.add(RateLimitInterceptor(dio));
  if (kDebugMode) dio.interceptors.add(_LoggingInterceptor());
  return dio;
}

/// Honours `429 Too Many Requests` + `Retry-After`, at most [maxRetries]
/// times. Other 4xx responses are never retried: REST Countries disables
/// free accounts whose failed-request ratio goes above 15%.
class RateLimitInterceptor extends Interceptor {
  RateLimitInterceptor(this._dio, {this.maxRetries = 2});

  final Dio _dio;
  final int maxRetries;

  static const _retryKey = 'rate_limit_retries';

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final attempt = (options.extra[_retryKey] as int?) ?? 0;
    if (err.response?.statusCode != 429 || attempt >= maxRetries) {
      return handler.next(err);
    }
    final wait =
        parseRetryAfter(err.response?.headers.value('retry-after')) ??
        Duration(seconds: 2 << attempt);
    final capped = wait > const Duration(seconds: 10)
        ? const Duration(seconds: 10)
        : wait;
    AppLogger.w('429 received, retrying in ${capped.inSeconds}s');
    await Future<void>.delayed(capped);
    options.extra[_retryKey] = attempt + 1;
    try {
      handler.resolve(await _dio.fetch<dynamic>(options));
    } on DioException catch (e) {
      handler.next(e);
    }
  }
}

class _LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.d('→ ${options.method} ${options.uri}');
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    AppLogger.d('← ${response.statusCode} ${response.requestOptions.uri}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.w(
      '✕ ${err.response?.statusCode ?? err.type.name} ${err.requestOptions.uri}',
    );
    handler.next(err);
  }
}
