
import 'package:dartz/dartz.dart';
import 'package:kccd_user/data/models/register_model.dart';
import 'package:kccd_user/domain/entities/register_entity.dart';
import '../../core/errors/failures.dart';
import '../../data/models/auth_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthModel>> login(String phone, String password);
  Future<Either<Failure, RegisterModel>> register(RegisterEntity registerEntity);
  Future<Either<Failure, void>> logout(String token);

}





