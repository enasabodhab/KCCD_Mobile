class SectionBooksState {}

class InitialState extends SectionBooksState {}

class LoadingState extends SectionBooksState {}
class SearchEmptyState extends SectionBooksState {}

class SuccessState extends SectionBooksState {
  List books;
  SuccessState(this.books);

}


class ErrorState extends SectionBooksState {
  String message;

  ErrorState(this.message);
}
