import 'package:flutter/material.dart';

class BottomText extends StatelessWidget {
  final String text1;
  final String text2;
  final void Function()? onPressed;
  const BottomText({super.key, required this.text1, required this.text2, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Text(text1),
        TextButton(onPressed:onPressed, child: Text(text2,style: TextStyle(fontWeight: FontWeight.bold),))
      ],
    );
  }
}


