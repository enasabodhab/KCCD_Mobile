import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';


class AuthButton extends StatelessWidget {
  final String buttonTitle;
  final  void Function()? onPressed;
  final Color?  color;
  final Color?  textColor;

  const AuthButton({super.key, required this.buttonTitle, this.onPressed, this.color=AppColors.secondaryColor, this.textColor=AppColors.whileColor
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(

        style: ElevatedButton.styleFrom(



            backgroundColor: color),


        onPressed:onPressed, child: Text(buttonTitle,style: TextStyle(color: textColor,fontWeight: FontWeight.bold,fontSize: 18),));
  }
}









