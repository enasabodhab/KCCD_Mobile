// lib/features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';

import '../../../core/errors/failures.dart';


class SubscribeLibraryUseCase {
  final LibraryRepository repository;

  SubscribeLibraryUseCase(this.repository);

  Future<Either<Failure, dynamic>> call() async {
    return await repository.subscribe();
  }
}
