import 'package:flutter/material.dart';
import 'package:kccd_user/core/constants/strings/drawer_strings_manager.dart';

import '../../routes/routes_manager.dart';
import '../drawer_widgets/drawer_item_widget.dart';
class LibraryWidget extends StatelessWidget {
  const LibraryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return drawerItem(
      icon: Icons.menu_book_sharp,
      title: DrawerStrings.library,
      onTap: (){

        Navigator.pushNamed(context, Routes.libSections);
      }
    );
  }
}
