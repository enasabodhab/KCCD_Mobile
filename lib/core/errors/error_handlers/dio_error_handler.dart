import 'package:dio/dio.dart';
import '../failures.dart';

Failure handleDioError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return ServerFailure('Request timeout', 408);

    case DioExceptionType.badCertificate:
      return ServerFailure('Bad certificate', 495);

    case DioExceptionType.badResponse:
      return _handleBadResponse(error.response!);

    case DioExceptionType.cancel:
      return ServerFailure('Request cancelled', 499);

    case DioExceptionType.connectionError:
      return NetworkFailure();

    case DioExceptionType.unknown:
      if (error.message?.contains('SocketException') ?? false) {
        return NetworkFailure();
      }
      return ServerFailure('Unknown error: ${error.message}', 500);
  }
}

ServerFailure _handleBadResponse(Response response) {
  final statusCode = response.statusCode ?? 500;
  String message = 'Server error';

  try {
    if (response.data is Map && response.data['message'] != null) {
      message = response.data['message'];
    } else {
      message = 'HTTP ${response.statusCode}';
    }
  } catch (_) {}

  return ServerFailure(message, statusCode);
}