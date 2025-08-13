// lib/features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../../data/models/auth_model.dart';
import '../repositories/auth_repositry.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, AuthModel>> call(String phone, String password) async {
    return await repository.login(phone, password);
  }
}
