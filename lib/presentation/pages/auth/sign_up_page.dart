import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/core/utils/page_redirect_functions.dart';
import '../../../core/constants/dimensions/padding.dart';
import '../../../core/constants/strings/auth_strings_manager.dart';
import '../../../core/utils/validators.dart';
import '../../../injection_container.dart';
import '../../bloc/auth/register/cubit.dart';
import '../../bloc/auth/register/state.dart';
import '../../routes/routes_manager.dart';
import '../../widgets/auth_widgets/bottom_text_widget.dart';
import '../../widgets/auth_widgets/button_widget.dart';
import '../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../widgets/auth_widgets/logo_widget.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<RegisterCubit>(),
      child: const _SignUpView(),
    );
  }
}

class _SignUpView extends StatelessWidget {
  const _SignUpView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<RegisterCubit, RegisterState>(
        listener: _handleRegisterStateChanges,
        builder: (context, state) {
          if (state is RegisterLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return _RegisterForm();
        },
      ),
    );
  }

  void _handleRegisterStateChanges(BuildContext context, RegisterState state) {
    final cubit = context.read<RegisterCubit>();
    if (state is RegisterError) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Center(child: Text(state.message))));
    }
    if (state is RegisterSuccess) {
      Navigator.pushReplacementNamed(
        context,
        determineRoutesViaRoel(cubit.preferences.userRole!),
      );
    }
  }
}

class _RegisterForm extends StatelessWidget {
  _RegisterForm();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RegisterCubit>();

    return Center(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p24,
            vertical: AppPadding.p40,
          ),
          children: [
            const AppLogo(),
            _UserFirstNameField(cubit: cubit),
            _UserFatherNameField(cubit: cubit),
            _UserLastNameField(cubit: cubit),
            _PhoneNumberField(cubit: cubit),
            _PasswordField(cubit: cubit),
            _SignUpButton(cubit: cubit, formKey: _formKey),
            const SizedBox(height: 16),
            const _SignUpRedirect(),
          ],
        ),
      ),
    );
  }
}

class _UserFirstNameField extends StatelessWidget {
  final RegisterCubit cubit;

  const _UserFirstNameField({required this.cubit});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: cubit.firstNameController,
      label: AuthStrings.firstName,
      suffixIcon: const Icon(Icons.person),
      keyboardType: TextInputType.name,
      validator: (value) => Validators.validateName(value),
    );
  }
}
class _UserFatherNameField extends StatelessWidget {
  final RegisterCubit cubit;

  const _UserFatherNameField({required this.cubit});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: cubit.fatherNameController,
      label: AuthStrings.fatherName,
      suffixIcon: const Icon(Icons.person),
      keyboardType: TextInputType.name,
      validator: (value) => Validators.validateName(value),
    );
  }
}class _UserLastNameField extends StatelessWidget {
  final RegisterCubit cubit;

  const _UserLastNameField({required this.cubit});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: cubit.lastNameController,
      label: AuthStrings.lastName,
      suffixIcon: const Icon(Icons.person),
      keyboardType: TextInputType.name,
      validator: (value) => Validators.validateName(value),
    );
  }
}

class _PhoneNumberField extends StatelessWidget {
  final RegisterCubit cubit;

  const _PhoneNumberField({required this.cubit});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      keyboardType: TextInputType.phone,
      controller: cubit.phoneController,
      label: AuthStrings.phoneNumber,
      suffixIcon: const Icon(Icons.phone),
      validator: (value) => Validators.validatePhoneNumber(value),
    );
  }
}

class _PasswordField extends StatelessWidget {
  final RegisterCubit cubit;

  const _PasswordField({required this.cubit});

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: cubit.passwordController,
      label: AuthStrings.password,
      suffixIcon: const Icon(Icons.key_outlined),
      obscureText: true,
      validator: (value) => Validators.validatePassword(value),
    );
  }
}

class _SignUpButton extends StatelessWidget {
  final RegisterCubit cubit;
  final GlobalKey<FormState> formKey;

  const _SignUpButton({required this.cubit, required this.formKey});

  @override
  Widget build(BuildContext context) {
    return AuthButton(
      buttonTitle: AuthStrings.signUp,
      onPressed: () {
        if (_validateForm(context)) {
          cubit.register();
          //cubit.test();
          //Navigator.pushReplacementNamed(context, Routes.homeRoute);
        }
      },
    );
  }

  bool _validateForm(BuildContext context) {
    return (formKey.currentState!.validate()); // Validate all form fields
  }
}

class _SignUpRedirect extends StatelessWidget {
  const _SignUpRedirect();

  @override
  Widget build(BuildContext context) {
    return BottomText(
      text1: AuthStrings.haveAccount,
      text2: AuthStrings.login,
      onPressed: () {
        Navigator.pushReplacementNamed(context, Routes.loginRoute);
      },
    );
  }
}
