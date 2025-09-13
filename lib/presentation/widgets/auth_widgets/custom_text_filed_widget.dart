import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final void Function()? onTap;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;
  final int? maxLines;

  const CustomTextField({
    super.key,
    this.controller,
    required this.label,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
    this.suffixIcon,
    this.onChanged,
    this.onTap, this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(

      padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 5),
      child: TextFormField(

        onTap: onTap,
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        onChanged: onChanged,


        style: Theme.of(context).textTheme.bodyMedium,
        decoration: InputDecoration(


          labelText: label,
          suffixIcon:  keyboardType == TextInputType.phone
              ? Padding(
            padding: const EdgeInsets.only(left: 10.0, right: 5),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  maxLines: obscureText ? 1 : maxLines,
                  '963+',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(width: 6),
                const Text('🇸🇾', style: TextStyle(fontSize: 18)),


              ],
            ),
          )
              : suffixIcon,
        ),

      ),
    );
  }
}
