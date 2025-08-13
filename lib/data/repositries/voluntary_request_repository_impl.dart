import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';


import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../../domain/repositories/VolunteerRequestRepository.dart';
import '../datasources/remote/apply_for_voluntary_data_source.dart';
import '../models/voluntary_error.dart';

class VoluntaryRequestRepositoryImp implements VoluntaryRequestRepository{
  VolunteerRemoteDataSource volunteerRemoteDataSource;
  final NetworkInfo networkInfo;


//checkPersonalInfo healthAndStudyInfo
  VoluntaryRequestRepositoryImp({required this.volunteerRemoteDataSource,required this.networkInfo});
  @override
  Future<Either<Failure, VoluntaryError>> checkPersonalInfo(Map personalInfo) {
    return _handleNetworkCall<VoluntaryError>(
        ()=>volunteerRemoteDataSource.checkPersonalInfo(personalInfo),
    );
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, VoluntaryError>> checkHealthAndStudyInfo(Map healthAndStudyInfo) {
    // TODO: implement checkPersonalInfo
    throw UnimplementedError();
  }

  Future<Either<Failure, T>> _handleNetworkCall<T>(
      Future<T> Function() apiCall,
      ) async {
    if (!await networkInfo.isConnected) {
      return Left(NetworkFailure());
    }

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


}


