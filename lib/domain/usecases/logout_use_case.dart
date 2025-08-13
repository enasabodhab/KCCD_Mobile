import 'package:dartz/dartz.dart';

import '../../core/errors/failures.dart';
import '../repositories/auth_repositry.dart';

class LogoutUseCase {
  final AuthRepository repository;

  LogoutUseCase(this.repository);

  Future<Either<Failure, void>> call(String token) async {
    return await repository.logout(token);
  }
}