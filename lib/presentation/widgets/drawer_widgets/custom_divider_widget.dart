import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions/padding.dart';
Widget customDivider(){

  return  Padding(
    padding:  EdgeInsets.symmetric(horizontal: AppPadding.p24),
    child: Divider(color: AppColors.primaryColorLight,
        thickness: 0,

      //indent: 16,
      //endIndent: 16,
  ),
  );
}