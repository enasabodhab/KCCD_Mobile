import 'package:bloc/bloc.dart';
import 'package:kccd_user/data/models/one_book_model.dart';
import 'package:kccd_user/domain/usecases/library/get_books_details_use_case.dart';

import 'state.dart';

class BookDetailsCubit extends Cubit<BookDetailsState> {
  final GetBooksDetailsUseCase getBooksDetailsUseCase;

  BookDetailsCubit({required this.getBooksDetailsUseCase})
    : super(InitialState());

  Future<void> getBookDetails(int bookId) async {
    emit(LoadingState());

    final result = await getBooksDetailsUseCase.call(bookId);

    result.fold((failure) => emit(ErrorState(failure.message)), (
      bookModel,
    ) async {
      Book? book = bookModel.book;

      emit(SuccessState(book!));
    });
  }
  Future<void> borrowBook(int bookId) async {
    emit(LoadingState());

    final result = await getBooksDetailsUseCase.call(bookId);

    result.fold((failure) => emit(ErrorState(failure.message)), (
      bookModel,
    ) async {
      Book? book = bookModel.book;

      emit(SuccessState(book!));
    });
  }
}
