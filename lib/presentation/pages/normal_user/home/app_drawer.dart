import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kccd_user/presentation/widgets/library/drawer_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/dimensions/radius.dart';
import '../../../../core/constants/strings/drawer_strings_manager.dart';
import '../../../../data/services/preference_service.dart';
import '../../../../injection_container.dart';
import '../../../bloc/auth/logout/cubit.dart';
import '../../../bloc/auth/logout/state.dart';
import '../../../routes/routes_manager.dart';
import '../../../widgets/auth_widgets/logout_widget.dart';
import '../../../widgets/drawer_widgets/custom_divider_widget.dart';
import '../../../widgets/drawer_widgets/drawer_item_widget.dart';
import '../../../widgets/drawer_widgets/name_widget.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final prefs = sl<SharedPreferences>();
    PreferencesService preferencesService=PreferencesService(prefs);
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.horizontal(
            left: Radius.circular(AppRadius.r16),
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryColorDark,
              AppColors.primaryColor,
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            drawerName(preferencesService.userName!),
            SizedBox(height: 30,),
            customDivider(),
            // drawerItem(
            //   icon: Icons.add,
            //   title: DrawerStrings.applyForGuarantee,
            //   onTap: () {
            //     Navigator.pushNamed(context, Routes.applyForGuarantee);
            //   },
            // ),
            drawerItem(
              icon: Icons.account_box_rounded,
              title: DrawerStrings.studentGuarantee,
            ),
            customDivider(),
            LibraryWidget(),
            customDivider(),
            drawerItem(
              icon: Icons.library_books,
              title: DrawerStrings.applyCourse,
            ),
            drawerItem(
              icon: Icons.book,
              title: DrawerStrings.myCourses,
            ),
            customDivider(),
            drawerItem(
              icon: Icons.person_pin_outlined,
              title: DrawerStrings.applyForVoluntary,
              onTap: () {
                Navigator.pushNamed(context, Routes.applyForVoluntaryMain);
              },
            ),
            drawerItem(
              icon: Icons.padding,
              title: DrawerStrings.myGuaranteedStudents,
            ),
            customDivider(),
            BlocConsumer<LogoutCubit, LogoutState>(
              listener: (context, state) {
                if (state is LogoutSuccess) {
                  // Add slight delay for smooth UI transition
                  Navigator.of(context, rootNavigator: true)
                      .pushNamedAndRemoveUntil(
                    Routes.loginRoute,
                        (route) => false,
                  );
                }
                if (state is LogoutError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.message)),
                  );
                }
              },
              builder: (context, state) {
                return LogoutWidget(context: context, state:state);
              },
            ),
          ],
        ),
      ),
    );
  }




}