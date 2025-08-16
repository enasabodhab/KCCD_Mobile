// lib/features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:kccd_user/data/models/subscription_status_model.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';

import '../../../core/errors/failures.dart';
import '../../../data/models/books_model.dart';


class GetMySubscriptionStatusUseCase {
  final LibraryRepository repository;

  GetMySubscriptionStatusUseCase(this.repository);

  Future<Either<Failure, SubscriptionStatusModel>> call() async {
    return await repository.getSubscriptionStatus();
  }
}
