import 'package:kccd_user/data/models/all_detection_tasks.dart';

class AllDetectionTasksState {}

class LoadingState extends AllDetectionTasksState {}

class SuccessState extends AllDetectionTasksState {
  AllDetectionTasksModel model;

  SuccessState(this.model);
}

class ErrorState extends AllDetectionTasksState {
  String error;

  ErrorState(this.error);
}
