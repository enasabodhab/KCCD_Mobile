
import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions/size.dart';
import '../../../core/theme/style_manager.dart';

class EnterInfo extends StatelessWidget {
  final String text;
  const EnterInfo({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return
      
      
      Text("$text :",style:getSemiBoldStyle(color: AppColors.darkGrey,fontSize: AppSize.s20));
  }
}
