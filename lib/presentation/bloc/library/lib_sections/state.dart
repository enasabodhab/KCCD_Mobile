class LibSectionsState {}
class InitialState extends LibSectionsState{}
class LoadingState extends LibSectionsState{}
class SearchEmptyState extends LibSectionsState{}
class SuccessState extends LibSectionsState{
  List sections ;
  SuccessState(this.sections);

}

class ErrorState extends LibSectionsState{
  String message;
  ErrorState(this.message);
}