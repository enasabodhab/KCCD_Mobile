// lib/features/auth/domain/usecases/login_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:kccd_user/data/models/one_book_model.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';

import '../../../core/errors/failures.dart';
import '../../../data/models/books_model.dart';


class GetBooksDetailsUseCase{
  final LibraryRepository repository;

  GetBooksDetailsUseCase(this.repository);

  Future<Either<Failure, OneBookModel>> call(int bookId) async {
    return await repository.getBookDetails(bookId);
  }
}
