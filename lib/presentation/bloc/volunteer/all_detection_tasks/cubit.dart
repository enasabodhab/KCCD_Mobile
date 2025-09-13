import 'package:bloc/bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kccd_user/app_links.dart';
import 'package:kccd_user/core/network/dio_client.dart';
import 'package:kccd_user/data/models/all_detection_tasks.dart';

import '../../../../core/network/network_info.dart';
import '../../../../core/utils/handleNetworkCall.dart';
import '../../../../data/services/preference_service.dart';
import 'state.dart';

class AllDetectionTasksCubit extends Cubit<AllDetectionTasksState> {
  AllDetectionTasksCubit(this.preferences) : super(LoadingState());
  final NetworkInfo networkInfo = GetIt.I<NetworkInfo>();

  final PreferencesService preferences;

  Future<AllDetectionTasksModel> apiCall() async {
    final response = await DioHelper.getData(
      url: AppLinks.getDetectionTasks,
      token: preferences.token,
      query: {'status': 'assigned'},
    );
    return AllDetectionTasksModel.fromJson(response.data);
  }

  getAllTasks() async {
    emit(LoadingState());

    final result = await handleNetworkCall<AllDetectionTasksModel>(
      networkInfo,
      apiCall,
    );
    print(result);
    result.fold(
      (failure) => emit(ErrorState(failure.message)),
      (model) => emit(SuccessState(model)),
    );


  }

}
