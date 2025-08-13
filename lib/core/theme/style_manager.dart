import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/dimensions/font_size.dart';
import '../constants/dimensions/font_weight.dart';

TextStyle _getTextStyle(
    double fontSize, Color fontColor, FontWeight fontWeight) {
  return GoogleFonts.cairo(
      color: fontColor,
      fontSize: fontSize,
      fontWeight: fontWeight,
      );
}

TextStyle getBoldStyle({double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, color, FontWeightManager.bold);
}

TextStyle getSemiBoldStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, color, FontWeightManager.semiBold);
}

TextStyle getMediumStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, color, FontWeightManager.medium);
}

TextStyle getRegularStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, color, FontWeightManager.regular);
}

TextStyle getLightStyle(
    {double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(fontSize, color, FontWeightManager.light);
}
