import 'dart:async';
import 'dart:io';

import 'package:country_details/bootstrap.dart';
import 'package:country_details/core/error/app_failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

DioException _response(int status, {Map<String, List<String>>? headers}) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: DioExceptionType.badResponse,
    response: Response<void>(
      requestOptions: options,
      statusCode: status,
      headers: Headers.fromMap(headers ?? {}),
    ),
  );
}

void main() {
  group('mapError', () {
    test('maps HTTP statuses', () {
      expect(mapError(_response(401)), isA<UnauthorizedFailure>());
      expect(mapError(_response(403)), isA<UnauthorizedFailure>());
      final limited = mapError(
        _response(
          429,
          headers: {
            'retry-after': ['7'],
          },
        ),
      );
      expect(limited, isA<RateLimitedFailure>());
      expect(
        (limited as RateLimitedFailure).retryAfter,
        const Duration(seconds: 7),
      );
      expect(mapError(_response(503)), isA<ServerFailure>());
    });

    test('only transient failures are transient', () {
      expect(mapError(_response(503)).isTransient, isTrue);
      expect(mapError(_response(404)).isTransient, isFalse);
      expect(mapError(_response(401)).isTransient, isFalse);
      expect(mapError(_response(429)).isTransient, isTrue);
    });

    test('maps timeouts, sockets and parse errors', () {
      final options = RequestOptions(path: '/x');
      expect(
        mapError(
          DioException(
            requestOptions: options,
            type: DioExceptionType.receiveTimeout,
          ),
        ),
        isA<TimeoutFailure>(),
      );
      expect(
        mapError(
          DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
          ),
        ),
        isA<NetworkFailure>(),
      );
      expect(mapError(const SocketException('x')), isA<NetworkFailure>());
      expect(mapError(TimeoutException('x')), isA<TimeoutFailure>());
      expect(mapError(const FormatException('x')), isA<ParseFailure>());
    });

    test('passes AppFailures through', () {
      const failure = MissingApiKeyFailure();
      expect(mapError(failure), same(failure));
    });
  });

  group('retryPolicy', () {
    test('retries transient failures with backoff, max 3 times', () {
      expect(
        retryPolicy(0, const NetworkFailure()),
        const Duration(milliseconds: 500),
      );
      expect(
        retryPolicy(1, const NetworkFailure()),
        const Duration(seconds: 1),
      );
      expect(retryPolicy(3, const NetworkFailure()), isNull);
    });

    test('never retries client errors or unknown errors', () {
      expect(retryPolicy(0, const UnauthorizedFailure()), isNull);
      expect(retryPolicy(0, const ServerFailure(statusCode: 404)), isNull);
      expect(retryPolicy(0, StateError('bug')), isNull);
    });
  });
}
