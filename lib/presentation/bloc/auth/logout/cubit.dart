import 'package:bloc/bloc.dart';

import '../../../../data/services/preference_service.dart';
import '../../../../domain/usecases/logout_use_case.dart';
import 'state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final PreferencesService preferencesService;
  final LogoutUseCase logoutUseCase;

  LogoutCubit({required this.preferencesService, required this.logoutUseCase})
    : super(const LogoutInitial());

  Future<void> logout() async {
    emit(const LogoutLoading());
    try {
      final token = preferencesService.token;
      print("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
      print(token);
      print("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%");
      if (token == null || token.isEmpty) {
        throw Exception('No token found');
      }

      print("Calling API logout...");
      final result = await logoutUseCase.call(token);

      result.fold(
        (failure) {
          print("API Logout failed: ${failure.message}");
          emit(LogoutError(failure.message));
        },
        (_) async {
          print("Clearing local data...");
          await preferencesService.clearAllData();
          print("Local data cleared successfully");
          emit(const LogoutSuccess());
        },
      );
    } catch (e) {
      print("Logout error: ${e.toString()}");
      emit(LogoutError("Failed to logout: ${e.toString()}"));
    }
  }
}
