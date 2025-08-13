import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/strings/drawer_strings_manager.dart';
import '../../../core/theme/style_manager.dart';
import '../../../injection_container.dart';
import '../../bloc/auth/logout/cubit.dart';
import '../../bloc/auth/logout/state.dart';
class LogoutWidget extends StatelessWidget {
  final LogoutState state;
  final BuildContext context;
  const LogoutWidget({super.key, required this.state, required this.context});

  @override
  Widget build(context) {
    return ListTile(
      leading: state is LogoutLoading
          ? const CircularProgressIndicator(color: Colors.grey,)
          : const Icon(Icons.logout,color: Colors.white,),
      title: Text(
        DrawerStrings.logout,
        style: getRegularStyle(
          fontSize: 16,
          color: state is LogoutLoading ? Colors.grey : Colors.white,
        ),
      ),
      onTap: () async {
        if (state is! LogoutLoading) {
          final shouldLogout = await _showLogoutConfirmation(context);
          if (shouldLogout) {
            context.read<LogoutCubit>().logout();
          }
        }
      },



    );
  }
  Future<bool> _showLogoutConfirmation(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        insetPadding: const EdgeInsets.symmetric(horizontal: 30),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.logout_rounded,
                size: 48,
                color: Colors.redAccent,
              ),
              const SizedBox(height: 16),
              const Text(
                'تأكيد تسجيل الخروج',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'هل أنت متأكد أنك تريد تسجيل الخروج؟',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context, false),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.grey),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('إلغاء'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('تأكيد'),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    ) ??
        false;
  }

}









