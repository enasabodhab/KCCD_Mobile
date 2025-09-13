import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../auth_widgets/custom_text_filed_widget.dart';
class CustomDatePicker extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final DateFormat? dateFormat;
  final DateTime initialDate;
  final String? Function(String?)? validator;
  final ValueChanged<DateTime> onDateSelected;

  const CustomDatePicker({
    super.key,
    required this.label,
    required this.controller,
    this.dateFormat,
    required this.initialDate,

    required this.onDateSelected, this.validator,
  });

  DateFormat get _dateFormat => dateFormat ?? DateFormat('yyyy-MM-dd');

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate:  DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColor,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != initialDate) {
      final dateOnly = DateTime(picked.year, picked.month, picked.day);
      final formatted = DateFormat('yyyy-MM-dd').format(dateOnly);
      controller.text = _dateFormat.format(dateOnly);
      onDateSelected(dateOnly);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(

      validator: validator,
      suffixIcon:Icon(Icons.calendar_view_day_outlined),
      label: label,
      controller: controller,
      onTap: () => _selectDate(context),

    );
  }
}