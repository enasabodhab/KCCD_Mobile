import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../errors/failures.dart';
import '../network/network_info.dart';

Future<Either<Failure, T>> handleNetworkCall<T>(
final NetworkInfo networkInfo,
Future<T> Function() apiCall,
    ) async {
  // if (!await networkInfo.isConnected) {
  //   return Left(NetworkFailure());
  // }

  try {
    final result = await apiCall();
    return Right(result);
  } on DioException catch (e) {
    return Left(ServerFailure.fromDioError(e));
  } on FormatException catch (_) {
    return Left(ServerFailure('Data parsing error'));
  } catch (e) {
    return Left(ServerFailure('Unexpected error: ${e.toString()}'));
  }
}

