import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/dimensions/padding.dart';
import '../../../core/constants/strings/auth_strings_manager.dart';
import '../../../core/utils/page_redirect_functions.dart';
import '../../../core/utils/validators.dart';
import '../../../injection_container.dart';
import '../../bloc/auth/login/cubit.dart';
import '../../bloc/auth/login/state.dart';
import '../../routes/routes_manager.dart';
import '../../widgets/auth_widgets/bottom_text_widget.dart';
import '../../widgets/auth_widgets/button_widget.dart';
import '../../widgets/auth_widgets/custom_text_filed_widget.dart';
import '../../widgets/auth_widgets/logo_widget.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<LoginCubit, AuthState>(
        listener: _handleAuthStateChanges,
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return _LoginForm();
        },
      ),
    );
  }

  void _handleAuthStateChanges(BuildContext context, AuthState state) {
    final cubit = context.read<LoginCubit>();
    if (state is AuthError) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(state.message)));
    }
    if (state is AuthAuthenticated) {
      Navigator.pushReplacementNamed(
        context,
        determineRoutesViaRoel(cubit.preferences.userRole!),
      );
    }
  }
}

class _LoginForm extends StatelessWidget {
  _LoginForm();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();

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
            _PhoneNumberField(cubit: cubit),
            _PasswordField(cubit: cubit),
            _LoginButton(cubit: cubit, formKey: _formKey),
            const SizedBox(height: 16),
            const _SignUpRedirect(),
          ],
        ),
      ),
    );
  }
}

class _PhoneNumberField extends StatelessWidget {
  final LoginCubit cubit;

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
  final LoginCubit cubit;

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

class _LoginButton extends StatelessWidget {
  final LoginCubit cubit;
  final GlobalKey<FormState> formKey;

  const _LoginButton({required this.cubit, required this.formKey});

  @override
  Widget build(BuildContext context) {
    return AuthButton(
      buttonTitle: AuthStrings.login,
      onPressed: () {
        if (_validateForm(context)) {
          cubit.login();
          //  cubit.login();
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
      text1: AuthStrings.doNotHaveAccount,
      text2: AuthStrings.signUp,
      onPressed: () {
        Navigator.pushReplacementNamed(context, Routes.signUpRoute);
      },
    );
  }
}
