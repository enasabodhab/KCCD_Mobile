import 'package:dartz/dartz.dart';
import 'package:kccd_user/data/models/register_model.dart';
import 'package:kccd_user/domain/entities/register_entity.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart'; // More descriptive name
import '../../core/utils/handleNetworkCall.dart';
import '../../domain/repositories/auth_repositry.dart';
import '../datasources/remote/auth_remote_data_source.dart';
import '../models/auth_model.dart';
import '../models/register_request_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, AuthModel>> login(
    String email,
    String password,
  ) async {
    return handleNetworkCall<AuthModel>(
      networkInfo,
      () => remoteDataSource.login(email, password),
    );
  }

  @override
  Future<Either<Failure, RegisterModel>> register(RegisterEntity entity) async {
    final model = RegisterRequestModel.fromEntity(entity);
    return handleNetworkCall<RegisterModel>(
      networkInfo,
      () => remoteDataSource.register(model),
    );
  }

  @override
  Future<Either<Failure, void>> logout(String token) async {
    return handleNetworkCall<void>(
            networkInfo,
            () => remoteDataSource.logout(token));
  }




}

