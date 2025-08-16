import 'package:bloc/bloc.dart';
import 'package:kccd_user/domain/usecases/library/get_my_subscription_status_use_case.dart';
import 'package:kccd_user/domain/usecases/library/subscrible_library_use_case.dart';

import 'state.dart';

class MySubscriptionCubit extends Cubit<MySubscriptionState> {
  final GetMySubscriptionStatusUseCase getMySubscriptionStatusUseCase;
  final SubscribeLibraryUseCase subscribeLibraryUseCase;

  MySubscriptionCubit({
    required this.getMySubscriptionStatusUseCase,
    required this.subscribeLibraryUseCase,
  }) : super(InitialState()) {
    getMyState();
  }

  getMyState() async {
    emit(LoadingState());

    final result = await getMySubscriptionStatusUseCase.call();

    result.fold((failure) => emit(ErrorState(failure.message)), (status) async {
      if (status.status!) {
        emit(Subscribed(status));
      } else {
        emit(NotSubscribed(status));
      }
    });
  }

  subscribe() async {
    emit(SubLoadingState());

    final result = await subscribeLibraryUseCase.call();

    result.fold((failure) => emit(ErrorState(failure.message)), (
      response,
    ) async {
      emit(SuccessState(response));
    });
  }
}
