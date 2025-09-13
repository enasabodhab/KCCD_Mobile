import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/logout/cubit.dart';
import '../../bloc/auth/logout/state.dart';
class LogoutWidget extends StatelessWidget {
  final LogoutState state;

  const LogoutWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: state is LogoutLoading
          ? const CircularProgressIndicator(color: Colors.grey)
          : const Icon(Icons.logout, color: Colors.white),
      title: Text(
        'تسجيل الخروج',
        style: TextStyle(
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
      builder: (context) => AlertDialog(
        title: const Text('تأكيد تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('إلغاء')),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('تأكيد')),
        ],
      ),
    ) ??
        false;
  }
}
