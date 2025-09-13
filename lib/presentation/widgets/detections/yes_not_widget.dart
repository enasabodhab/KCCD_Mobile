import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../data/datasources/local/lists_data.dart';
// YesNoChips تدعم onChanged لتحديث State مباشرة
class YesNoChips extends StatelessWidget {
  final bool? choice;              // القيمة محفوظة من الـ Cubit
  final Function(bool)? onChanged;

  const YesNoChips({super.key, this.choice, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: yesNoMap.entries.map((entry) {
        final result = entry.key;   // true / false
        final title = entry.value;  // "نعم" / "لا"

        return ChoiceChip(
          label: Text(title),
          selected: choice == result,   // إذا null → ما يتحدد شي
          selectedColor: AppColors.primaryColorLight,
          backgroundColor: Colors.grey.shade200,
          labelStyle: TextStyle(
            color: choice == result ? Colors.white : Colors.black87,
          ),
          onSelected: (_) {
            if (onChanged != null) {
              onChanged!(result);   // نرسل القيمة للـ Cubit
            }
          },
        );
      }).toList(),
    );
  }
}
