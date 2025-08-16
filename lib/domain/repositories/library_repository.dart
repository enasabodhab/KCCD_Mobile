import 'package:dartz/dartz.dart';
import 'package:kccd_user/data/models/one_book_model.dart';
import 'package:kccd_user/data/models/subscription_request_model.dart';
import 'package:kccd_user/data/models/subscription_status_model.dart';

import '../../core/errors/failures.dart';
import '../../data/models/books_model.dart';
import '../../data/models/section_model.dart';

abstract class LibraryRepository{
  Future<Either<Failure, SectionModel>> getSections();
  Future<Either<Failure, SectionModel>> searchSections(String sectionName);
  Future<Either<Failure, BooksModel>> getBooks(int sectionId);
  Future<Either<Failure, OneBookModel>> getBookDetails(int bookId);
  Future<Either<Failure, BooksModel>> searchBooks(String bookName,int sectionId);
  Future<Either<Failure, SubscriptionRequestModel>> subscribe();
  Future<Either<Failure, BooksModel>> borrowBook(int bookId);
  Future<Either<Failure, BooksModel>> getMyBorrowedBooks();
  Future<Either<Failure, SubscriptionStatusModel>> getSubscriptionStatus();


}