import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:kccd_user/domain/usecases/library/search_book_use_case.dart';

import '../../../../data/models/book_model.dart';
import '../../../../domain/usecases/library/get_books_use_case.dart';
import '../../../../domain/usecases/register_use_case.dart';
import 'state.dart';

class SectionBooksCubit extends Cubit<SectionBooksState> {
  final GetBooksUseCase getBooksUseCase;
  final SearchBooksUseCase searchBooksUseCase;

  SectionBooksCubit({
    required this.getBooksUseCase,
    required this.searchBooksUseCase,
  }) : super(InitialState()) {
    bookNameController.addListener(_onSearchTextChanged);
  }

  void _onSearchTextChanged() {
    if (bookNameController.text.isEmpty) {
      emit(SuccessState(books));
    }
  }

  TextEditingController bookNameController = TextEditingController();
  List<Books> books = [];
  List<Books> searchBooks = [];

  Future<void> getBooks(int sectionId) async {
    emit(LoadingState());

    final result = await getBooksUseCase.call(sectionId);

    result.fold((failure) => emit(ErrorState(failure.message)), (
      bookModel,
    ) async {
      books = bookModel.books ?? [];
      emit(SuccessState(books));
    });
  }

  Future<void> searchBook(int sectionId) async {
    emit(LoadingState());

    final result = await searchBooksUseCase.call(bookNameController.text,sectionId);

    result.fold((failure) => emit(ErrorState(failure.message)), (
      bookModel,
    ) async {
      searchBooks = bookModel.books ?? [];
      if(searchBooks.isEmpty) {
        emit(SearchEmptyState());
      }
      else {
      emit(SuccessState(searchBooks));}
    });
  }
}
