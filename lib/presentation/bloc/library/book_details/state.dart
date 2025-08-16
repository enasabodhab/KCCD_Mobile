import '../../../../data/models/one_book_model.dart';

class BookDetailsState {}

class InitialState extends BookDetailsState {}

class LoadingState extends BookDetailsState {}

class SuccessState extends BookDetailsState {
  Book book;
  SuccessState(this.book);
}

class ErrorState extends BookDetailsState {
  String message;

  ErrorState(this.message);
}
