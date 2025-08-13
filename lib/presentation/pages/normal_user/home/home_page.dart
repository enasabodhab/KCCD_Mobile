import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/strings/drawer_strings_manager.dart';
import '../../../../injection_container.dart';
import '../../../bloc/auth/logout/cubit.dart';
import 'app_drawer.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LogoutCubit>(),
      child: Scaffold(
          appBar: AppBar(title: Text(DrawerStrings.home),),

          drawer: AppDrawer(),
         //body:TaskListPage()
      ),);
  }

}