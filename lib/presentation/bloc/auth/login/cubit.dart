import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import '../../../../data/services/preference_service.dart';
import '../../../../domain/usecases/login_use_case.dart';
import 'state.dart';

//٠ ١ ٢ ٣ ٤ ٥ ٦ ٧ ٨ ٩
class LoginCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final PreferencesService preferences;
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // final LogoutUseCase logoutUseCase;

  LoginCubit({
    required this.preferences,
    required this.loginUseCase,

    // required this.logoutUseCase,
  }) : super(AuthInitial());

  Future<void> login() async {
    emit(AuthLoading());
    final result = await loginUseCase(
      phoneController.text,
      passwordController.text,
    );
    result.fold((failure) => emit(AuthError(failure.message)), (
      authModel,
    ) async {
      await preferences.saveUserData(authModel);
      emit(AuthAuthenticated(authModel));

      print(preferences.token);
      print(preferences.userRole);
    });
  }
}
