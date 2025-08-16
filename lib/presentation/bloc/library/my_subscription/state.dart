import 'package:kccd_user/data/models/subscription_request_model.dart';
import 'package:kccd_user/data/models/subscription_status_model.dart';

class MySubscriptionState {}

class InitialState extends MySubscriptionState {}

class LoadingState extends MySubscriptionState {}
class SubLoadingState extends MySubscriptionState {}

class ErrorState extends MySubscriptionState {
  final String message;

  ErrorState(this.message);
}

class NotSubscribed extends MySubscriptionState {
  SubscriptionStatusModel status;

  NotSubscribed(this.status);
}

class Subscribed extends MySubscriptionState {
  SubscriptionStatusModel status;

  Subscribed(this.status);
}

class SuccessState extends MySubscriptionState {
  SubscriptionRequestModel response;

  SuccessState(this.response);
}
