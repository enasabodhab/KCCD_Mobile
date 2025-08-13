class BookDetailsState {

}

class InitialState extends BookDetailsState{}
class BookLoadingState extends BookDetailsState{}
class SubLoadingState extends BookDetailsState{}
class SuccessState extends BookDetailsState{}
class ErrorState extends BookDetailsState{
  String message;
  ErrorState(this.message);
}