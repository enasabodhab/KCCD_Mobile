
import 'package:dartz/dartz.dart';
import 'package:kccd_user/data/models/register_model.dart';
import 'package:kccd_user/domain/entities/register_entity.dart';

import '../../core/errors/failures.dart';
import '../../data/models/auth_model.dart';
import '../repositories/auth_repositry.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, RegisterModel>> call(RegisterEntity registerEntity) async {
    return await repository.register(registerEntity);
  }
}
