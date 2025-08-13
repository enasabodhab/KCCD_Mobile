
abstract class ApplyForVoluntaryState {}
class InitialState extends ApplyForVoluntaryState{}
class LoadingState extends ApplyForVoluntaryState{}
class ShowHealthFiledState extends ApplyForVoluntaryState{}
class NotShowHealthFiledState extends ApplyForVoluntaryState{}
//class ShowSpecialFiledState extends ApplyForVoluntaryState{}
class NotShowSpecialFiledState extends ApplyForVoluntaryState{}
class ShowEduFields extends ApplyForVoluntaryState{}
class ErrorState extends ApplyForVoluntaryState{
  final String message;
  ErrorState({required this.message});



}
class SuccessState extends ApplyForVoluntaryState{}
class VoluntaryFormState extends ApplyForVoluntaryState {
  final bool showHealthField;
  final bool showEduFields;
  final String? errorMessage;
  final bool isLoading;

  VoluntaryFormState({
    this.showHealthField = false,
    this.showEduFields = false,
    this.errorMessage,
    this.isLoading = false,
  });

  VoluntaryFormState copyWith({
    bool? showHealthField,
    bool? showEduFields,
    String? errorMessage,
    bool? isLoading,
  }) {
    return VoluntaryFormState(
      showHealthField: showHealthField ?? this.showHealthField,
      showEduFields: showEduFields ?? this.showEduFields,
      errorMessage: errorMessage ?? this.errorMessage,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
