import 'package:flutter/material.dart';
import 'package:todo_project/app/themes/widget_theme/appBar_theme.dart';
import 'package:todo_project/app/themes/widget_theme/elevatedButtonTheme.dart';
import 'package:todo_project/app/themes/widget_theme/textFieldTheme.dart';

class AppTheme {
  AppTheme._();

  static ThemeData appTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    inputDecorationTheme: TextFieldTheme.inputDecorationTheme,
    elevatedButtonTheme: RElevatedButtonTheme.elevatedButtonTheme,
    appBarTheme: RAppBarTheme.appBarTheme,
  );
}
