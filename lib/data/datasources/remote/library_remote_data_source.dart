import 'package:kccd_user/app_links.dart';
import 'package:kccd_user/core/network/dio_client.dart';
import '../../../injection_container.dart';
import '../../models/book_model.dart';
import '../../models/section_model.dart';
import '../../models/subscribe_model.dart';
import '../../services/preference_service.dart';

abstract class LibraryRemoteDataSource {
  Future<SectionModel> getSections();

  Future<SectionModel> searchSections(String sectionName);

  Future<BookModel> getBooks(int sectionId);
  Future<BookModel> getBookDetails(int bookId);

  Future<BookModel> searchBooks(String bookName,int sectionId);

  Future<BookModel> searchBooksBySection(String bookName, int sectionId);

  Future<SubscribeModel> subscribe();

  Future<BookModel> borrowBook(int bookId);

  Future<BookModel> getMyBorrowedBooks();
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
  Future<BookModel> getBooks(int sectionId) async {
    final response = await DioHelper.getData(
      url: "${AppLinks.getBooks}$sectionId",
      token: token,
    );
    return BookModel.fromJson(response.data);
  }

  @override
  Future<BookModel> borrowBook(int id) async {
    final response = await DioHelper.postData(
      url: "${AppLinks.borrowBook}$id",
      token: token,
      data: {'book_id': id},
    );
    return BookModel.fromJson(response.data);
  }

  @override
  Future<BookModel> getMyBorrowedBooks() async {
    final response = await DioHelper.getData(
      url: AppLinks.myBorrowedBooks,
      token: token,
    );
    return BookModel.fromJson(response.data);
  }

  @override
  Future<BookModel> searchBooks(String bookName, int sectionId) async {
    final response = await DioHelper.getData(
      token: token,
      url: AppLinks.searchBook,
      query: {'title': bookName, 'section_id': sectionId},
    );
    return BookModel.fromJson(response.data);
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
  Future<BookModel> searchBooksBySection(String bookName, int sectionId) async {
    final response = await DioHelper.getData(
      token: token,
      url: AppLinks.searchBook,
      query: {'title': bookName, 'section_id': sectionId},
    );
    return BookModel.fromJson(response.data);
  }

  @override
  Future<SubscribeModel> subscribe() async {
    final response = await DioHelper.postData(
      token: token,
      url: AppLinks.searchBook,
      data: {},
    );
    return SubscribeModel.fromJson(response.data);
  }

  @override
  Future<BookModel> getBookDetails(int bookId) async {
    final response = await DioHelper.postData(
      token: token,
      url: AppLinks.searchBook,
      data: {},
    );
    return BookModel.fromJson(response.data);
  }
}
