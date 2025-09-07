import 'package:free2play/app/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

TextStyle globalTextStyle(
        {required double fontSize,
        Color? color,
        double? letterSpacing,
        FontWeight? fontWeight,
        TextDecoration? decoration}) =>
    TextStyle(
      color: color ?? AppColors.dark,
      fontSize: fontSize,
      //letterSpacing: letterSpacing ?? 0.5,
      fontWeight: fontWeight ?? FontWeight.w600,
      fontFamily: 'ITCAvantGarde',
      decoration: decoration ?? TextDecoration.none,
    );

TextStyle globalTextStyle2(
        {required double fontSize,
        Color? color,
        double? letterSpacing,
        FontWeight? fontWeight,
        TextDecoration? decoration}) =>
    TextStyle(
      color: color ?? AppColors.dark,
      fontSize: fontSize,
      //letterSpacing: letterSpacing ?? 0.5,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontFamily: 'ITCAvantGardePro-Md',
      decoration: decoration ?? TextDecoration.none,
    );
