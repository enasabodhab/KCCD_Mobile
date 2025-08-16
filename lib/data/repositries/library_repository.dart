import 'package:dartz/dartz.dart';
import 'package:kccd_user/core/errors/failures.dart';
import 'package:kccd_user/core/utils/handleNetworkCall.dart';
import 'package:kccd_user/data/datasources/remote/library_remote_data_source.dart';
import 'package:kccd_user/data/models/one_book_model.dart';
import 'package:kccd_user/data/models/subscription_request_model.dart';
import 'package:kccd_user/domain/repositories/library_repository.dart';

import '../../core/network/network_info.dart';
import '../models/books_model.dart';
import '../models/section_model.dart';
import '../models/subscription_status_model.dart';

class LibraryRepositoryImp implements LibraryRepository {
  final LibraryRemoteDataSource libraryRemoteDataSource;
  final NetworkInfo networkInfo;

  LibraryRepositoryImp({
    required this.libraryRemoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, BooksModel>> borrowBook(int bookId) {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.borrowBook(bookId),
    );
  }

  @override
  Future<Either<Failure, BooksModel>> getBooks(int sectionId) {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.getBooks(sectionId),
    );
  }

  @override
  Future<Either<Failure, BooksModel>> getMyBorrowedBooks() {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.getMyBorrowedBooks(),
    );
  }

  @override
  Future<Either<Failure, SectionModel>> getSections() {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.getSections(),
    );
  }

  @override
  Future<Either<Failure, BooksModel>> searchBooks(
    String bookName,
    int sectionId,
  ) {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.searchBooks(bookName, sectionId),
    );
  }

  @override
  Future<Either<Failure, SectionModel>> searchSections(String sectionName) {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.searchSections(sectionName),
    );
  }

  @override
  Future<Either<Failure, SubscriptionRequestModel>> subscribe() {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.subscribe(),
    );
  }

  @override
  Future<Either<Failure, OneBookModel>> getBookDetails(int bookId) {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.getBookDetails(bookId),
    );
  }

  @override
  Future<Either<Failure, SubscriptionStatusModel>> getSubscriptionStatus() {
    return handleNetworkCall(
      networkInfo,
      () => libraryRemoteDataSource.getMySubscriptionStatus(),
    );
  }
}
