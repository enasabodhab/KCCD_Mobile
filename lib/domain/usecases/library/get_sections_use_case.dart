// lib/features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';

import '../../../core/errors/failures.dart';
import '../../../data/models/section_model.dart';


class GetSectionsUseCase {
  final LibraryRepository repository;

  GetSectionsUseCase(this.repository);

  Future<Either<Failure, SectionModel>> call() async {
    return await repository.getSections();
  }
}
