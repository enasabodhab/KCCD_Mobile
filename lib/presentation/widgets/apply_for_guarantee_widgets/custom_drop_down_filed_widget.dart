import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/dimensions/font_size.dart';
import '../../../core/constants/dimensions/radius.dart';
import '../../../core/theme/style_manager.dart';

Widget customDropDownField<T>({
  required String hint,
  required List<DropdownMenuItem<T>> items,
  required T? value,
  required void Function(T?)? onChanged,
  String? Function(T?)? validator,
  String? errorText,
  EdgeInsetsGeometry? padding,
}) {
  return Padding(
    padding: padding ?? const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
    child: DropdownButtonFormField<T>(

      style: getMediumStyle(color: AppColors.darkGrey, fontSize: FontSize.s16),
      validator: validator,
      value: value,
      items: items,

      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: hint,
//        hintText: hint,
        errorText: errorText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.r8),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
      isExpanded: true,
      //hint: Text(hint,),


    ),
  );
}
