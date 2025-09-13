import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions/font_size.dart';
import '../constants/dimensions/padding.dart';
import '../constants/dimensions/radius.dart';
import '../constants/dimensions/size.dart';
import 'font_manager.dart';
import 'style_manager.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    fontFamily: FontConstants.fontFamily,
    //main colors
    primaryColor: AppColors.primaryColor,

    // primaryColorDark: AppColors.darkPrimary,
    // primaryColorLight: AppColors.lightPrimary,
    // disabledColor: AppColors.grey1,
    // splashColor: AppColors.lightPrimary,
    //............................................................................
    //icon them

    //card theme
    cardTheme: CardThemeData(
      //
      // color: AppColors.white,
      // shadowColor: AppColors.grey,
      // elevation: AppSize.s14,
    ),
    iconTheme: const IconThemeData(color: AppColors.whileColor),
    //app bar theme
    appBarTheme: AppBarTheme(
      iconTheme: const IconThemeData(color: AppColors.whileColor),

      centerTitle: true,
      color: AppColors.primaryColor,
      elevation: 14,
      shadowColor: Colors.grey,
      titleTextStyle: getRegularStyle(
        fontSize: FontSize.s20,
        color: AppColors.whileColor,
      ),
    ),
    //drawer theme
    listTileTheme: ListTileThemeData(
      titleTextStyle: getRegularStyle(color: AppColors.whileColor),
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: AppColors.primaryColor,
      width: 280,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(AppRadius.r16),
        ),
      ),
    ),

    //button theme
    // buttonTheme: ButtonThemeData(
    //   shape: const StadiumBorder(),
    //   disabledColor: AppColors.grey1,
    //   buttonColor: AppColors.primary,
    //   splashColor: AppColors.lightPrimary,
    // ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
        textStyle: getRegularStyle(
          color: AppColors.secondaryColor,
          fontSize: FontSize.s18,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12),
        ),
      ),
    ),

    //text theme
    textTheme: TextTheme(
      displayLarge: getSemiBoldStyle(
        color: AppColors.darkGrey,
        fontSize: FontSize.s16,
      ),
      headlineMedium: getRegularStyle(
        color: AppColors.darkGrey,
        fontSize: FontSize.s16,
      ),
      titleLarge: getSemiBoldStyle(
        color: AppColors.lightGrey,
        fontSize: FontSize.s16,
      ),
      titleMedium: getMediumStyle(
        color: AppColors.lightGrey,
        fontSize: FontSize.s16,
      ),
      bodyMedium: getRegularStyle(color: AppColors.darkGrey,fontSize: FontSize.s16),
    ),

    inputDecorationTheme: InputDecorationTheme(
      labelStyle: getMediumStyle(color: AppColors.grey1),
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16,
        vertical: AppPadding.p14,
      ),
      filled: true,
      fillColor: AppColors.greyColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.r8),
        borderSide: BorderSide(color: AppColors.lightGrey, width: AppSize.s1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.r8),
        borderSide: BorderSide(color: AppColors.lightGrey, width: AppSize.s1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.r8),
        borderSide: BorderSide(color: AppColors.lightGrey, width: AppSize.s1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.r8),
        borderSide: BorderSide(color: AppColors.error, width: AppSize.s1_5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.r8),
        borderSide: BorderSide(color: AppColors.error, width: AppSize.s1_5),
      ),
    ),

    dropdownMenuTheme: DropdownMenuThemeData(
inputDecorationTheme: InputDecorationTheme(
  hintStyle: getMediumStyle(color: AppColors.grey1),
  labelStyle: getMediumStyle(color: AppColors.grey1),
  // باقي الخصائص
),
      textStyle: getMediumStyle(color: AppColors.secondaryColor),
      menuStyle: MenuStyle(

        backgroundColor: WidgetStatePropertyAll(Colors.white),
        elevation: WidgetStatePropertyAll(4),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    ),
  );
}
