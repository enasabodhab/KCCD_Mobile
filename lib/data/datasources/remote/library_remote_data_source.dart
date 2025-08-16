import 'package:kccd_user/app_links.dart';
import 'package:kccd_user/core/network/dio_client.dart';
import 'package:kccd_user/data/models/one_book_model.dart';
import 'package:kccd_user/data/models/subscription_request_model.dart';
import '../../../injection_container.dart';
import '../../models/books_model.dart';
import '../../models/section_model.dart';
import '../../models/subscription_status_model.dart';
import '../../services/preference_service.dart';

abstract class LibraryRemoteDataSource {
  Future<SectionModel> getSections();

  Future<SectionModel> searchSections(String sectionName);

  Future<BooksModel> getBooks(int sectionId);

  Future<OneBookModel> getBookDetails(int bookId);

  Future<BooksModel> searchBooks(String bookName, int sectionId);

  Future<BooksModel> searchBooksBySection(String bookName, int sectionId);

  Future<SubscriptionRequestModel> subscribe();

  Future<SubscriptionStatusModel> getMySubscriptionStatus();

  Future<BooksModel> borrowBook(int bookId);

  Future<BooksModel> getMyBorrowedBooks();
}

class LibraryRemoteDataSourceImp implements LibraryRemoteDataSource {
  final prefs = sl<PreferencesService>();

  String? get token => prefs.token;

  @override
  Future<SectionModel> getSections() async {
    final response = await DioHelper.getData(
      url: AppLinks.getSections,
      token: token,
    );
    return SectionModel.fromJson(response.data);
  }

  @override
  Future<BooksModel> getBooks(int sectionId) async {
    final response = await DioHelper.getData(
      url: "${AppLinks.getBooks}$sectionId",
      token: token,
    );
    return BooksModel.fromJson(response.data);
  }

  @override
  Future<BooksModel> borrowBook(int id) async {
    final response = await DioHelper.postData(
      url: "${AppLinks.borrowBook}$id",
      token: token,
      data: {'book_id': id},
    );
    return BooksModel.fromJson(response.data);
  }

  @override
  Future<BooksModel> getMyBorrowedBooks() async {
    final response = await DioHelper.getData(
      url: AppLinks.myBorrowedBooks,
      token: token,
    );
    return BooksModel.fromJson(response.data);
  }

  @override
  Future<BooksModel> searchBooks(String bookName, int sectionId) async {
    final response = await DioHelper.getData(
      token: token,
      url: AppLinks.searchBook,
      query: {'title': bookName, 'section_id': sectionId},
    );
    return BooksModel.fromJson(response.data);
  }

  @override
  Future<SectionModel> searchSections(String sectionName) async {
    final response = await DioHelper.getData(
      token: token,
      url: AppLinks.searchSection,
      query: {'SectionName': sectionName},
    );
    return SectionModel.fromJson(response.data);
  }

  @override
  Future<BooksModel> searchBooksBySection(
    String bookName,
    int sectionId,
  ) async {
    final response = await DioHelper.getData(
      token: token,
      url: AppLinks.searchBook,
      query: {'title': bookName, 'section_id': sectionId},
    );
    return BooksModel.fromJson(response.data);
  }

  @override
  Future<SubscriptionRequestModel> subscribe() async {
    final response = await DioHelper.postData(
      token: token,
      url: AppLinks.subscriptionRequest,
      data: {},
    );
    return SubscriptionRequestModel.fromJson(response.data);
  }

  @override
  Future<OneBookModel> getBookDetails(int bookId) async {
    final response = await DioHelper.getData(
      token: token,
      url: "${AppLinks.getBookById}$bookId",
    );
    return OneBookModel.fromJson(response.data);
  }

  @override
  Future<SubscriptionStatusModel> getMySubscriptionStatus() async {
    final response = await DioHelper.getData(
      token: token,
      url: AppLinks.mySubscriptionStatus,
    );
    return SubscriptionStatusModel.fromJson(response.data);
  }
}
