import 'package:dartz/dartz.dart';
import 'package:kccd_user/data/models/subscribe_model.dart';

import '../../core/errors/failures.dart';
import '../../data/models/book_model.dart';
import '../../data/models/section_model.dart';

abstract class LibraryRepository{
  Future<Either<Failure, SectionModel>> getSections();
  Future<Either<Failure, SectionModel>> searchSections(String sectionName);
  Future<Either<Failure, BookModel>> getBooks(int sectionId);
  Future<Either<Failure, BookModel>> searchBooks(String bookName,int sectionId);
  Future<Either<Failure, SubscribeModel>> subscribe();
  Future<Either<Failure, BookModel>> borrowBook(int bookId);
  Future<Either<Failure, BookModel>> getMyBorrowedBooks();


}