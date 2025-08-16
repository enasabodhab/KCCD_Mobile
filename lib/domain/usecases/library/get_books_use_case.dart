// lib/features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';

import '../../../core/errors/failures.dart';
import '../../../data/models/books_model.dart';


class GetBooksUseCase {
  final LibraryRepository repository;

  GetBooksUseCase(this.repository);

  Future<Either<Failure, BooksModel>> call(int sectionId) async {
    return await repository.getBooks(sectionId);
  }
}
