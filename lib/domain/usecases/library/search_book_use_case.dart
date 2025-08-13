// lib/features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';

import '../../../core/errors/failures.dart';
import '../../../data/models/book_model.dart';


class SearchBooksUseCase {
  final LibraryRepository repository;

  SearchBooksUseCase(this.repository);

  Future<Either<Failure, BookModel>> call(String bookName,int sectionId) async {
    return await repository.searchBooks(bookName,sectionId);
  }
}
