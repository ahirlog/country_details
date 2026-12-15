import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';

/// Every error the data layer can surface. The repository only ever throws
/// these, so the UI can switch over them exhaustively.
sealed class AppFailure implements Exception {
  const AppFailure([this.cause]);

  final Object? cause;

  /// Worth retrying automatically (with backoff).
  bool get isTransient => false;

  @override
  String toString() => '$runtimeType(${cause ?? ''})';
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure([super.cause]);

  @override
  bool get isTransient => true;
}

final class TimeoutFailure extends AppFailure {
  const TimeoutFailure([super.cause]);

  @override
  bool get isTransient => true;
}

/// 401/403: bad or disabled key. Never retried.
final class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure([super.cause]);
}

final class RateLimitedFailure extends AppFailure {
  const RateLimitedFailure({this.retryAfter, Object? cause}) : super(cause);

  final Duration? retryAfter;

  @override
  bool get isTransient => true;
}

final class ServerFailure extends AppFailure {
  const ServerFailure({this.statusCode, Object? cause}) : super(cause);

  final int? statusCode;

  /// 5xx may recover; other 4xx won't, and retrying them counts against the
  /// account's failed-request budget.
  @override
  bool get isTransient => (statusCode ?? 500) >= 500;
}

final class ParseFailure extends AppFailure {
  const ParseFailure([super.cause]);
}

final class CacheFailure extends AppFailure {
  const CacheFailure([super.cause]);
}

final class MissingApiKeyFailure extends AppFailure {
  const MissingApiKeyFailure();
}

/// Converts any thrown object into an [AppFailure].
AppFailure mapError(Object error) {
  return switch (error) {
    AppFailure() => error,
    DioException() => _mapDio(error),
    SocketException() => NetworkFailure(error),
    TimeoutException() => TimeoutFailure(error),
    FormatException() ||
    TypeError() ||
    CheckedFromJsonException() => ParseFailure(error),
    FileSystemException() => CacheFailure(error),
    _ => ServerFailure(cause: error),
  };
}

AppFailure _mapDio(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return TimeoutFailure(e);
    case DioExceptionType.connectionError:
    case DioExceptionType.cancel:
      return NetworkFailure(e);
    case DioExceptionType.badCertificate:
      return ServerFailure(cause: e);
    case DioExceptionType.badResponse:
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) return UnauthorizedFailure(e);
      if (status == 429) {
        return RateLimitedFailure(
          retryAfter: parseRetryAfter(e.response?.headers.value('retry-after')),
          cause: e,
        );
      }
      return ServerFailure(statusCode: status, cause: e);
    case DioExceptionType.unknown:
      final inner = e.error;
      if (inner is SocketException) return NetworkFailure(e);
      if (inner is FormatException) return ParseFailure(e);
      return NetworkFailure(e);
  }
}

Duration? parseRetryAfter(String? value) {
  if (value == null) return null;
  final seconds = int.tryParse(value.trim());
  return seconds == null ? null : Duration(seconds: seconds);
}
