
import 'package:kccd_user/data/models/register_model.dart';


abstract class RegisterState {}

class RegisterInitial extends RegisterState {}

class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final RegisterModel authModel;

  RegisterSuccess(this.authModel);
}

class RegisterError extends RegisterState {
  final String message;

  RegisterError(this.message);
}
