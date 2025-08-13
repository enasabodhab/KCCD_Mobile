import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions/font_size.dart';
import '../../../core/theme/style_manager.dart';

Widget drawerName(String name){
  return Column(
    children: [
      Icon(Icons.person,size: 100,
      ),
      Text(name,style: getBoldStyle(color: AppColors.whileColor,fontSize: FontSize.s20),),
    ],
  );
}