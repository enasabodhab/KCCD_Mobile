import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:kccd_user/app_links.dart';
import 'package:kccd_user/core/constants/strings/errors_strings_manager.dart';
import 'package:kccd_user/core/network/dio_client.dart';
import '../../../../data/services/preference_service.dart';
import '../../../../domain/entities/register_entity.dart';
import '../../../../domain/usecases/register_use_case.dart';
import 'state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase registerUseCase;
  final PreferencesService preferences;
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController fatherNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  get entity => RegisterEntity(
    firstName: firstNameController.text,
    fatherName: fatherNameController.text,
    lastName: lastNameController.text,
    phoneNumber: "00963${phoneController.text}",
    password: passwordController.text,
  );

  RegisterCubit({required this.preferences, required this.registerUseCase})
    : super(RegisterInitial());

  Future<void> register() async {
    emit(RegisterLoading());

    final result = await registerUseCase.call(entity);

    result.fold((failure) => emit(RegisterError(failure.message)), (
      registerModel,
    ) async {
      try {
        await preferences.saveUserDataRegister(registerModel);
        // final _ = await DioHelper.postData(
        //   url: AppLinks.saveFcm,
        //   data: {
        //     'user_id': preferences.userId,
        //     'fcm_token': preferences.deviceToken,
        //   },
        // );

        emit(RegisterSuccess(registerModel));
      } catch (e) {
        emit(RegisterError(ErrorsStrings.prefSavingError));
        //'Failed to save user data')
      }
    });
  }
}
