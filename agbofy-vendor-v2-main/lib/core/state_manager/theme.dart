import 'package:flutter/material.dart'
    show
        Alignment,
        AppBarTheme,
        BorderRadius,
        BorderSide,
        ButtonStyle,
        ButtonTextTheme,
        ButtonThemeData,
        CardTheme,
        Colors,
        DialogTheme,
        DividerThemeData,
        EdgeInsets,
        FilledButtonThemeData,
        FloatingActionButtonThemeData,
        IconThemeData,
        InputDecorationTheme,
        MaterialStatePropertyAll,
        OutlineInputBorder,
        OutlinedButtonThemeData,
        ProgressIndicatorThemeData,
        Radius,
        RoundedRectangleBorder,
        TabBarTheme,
        TextButtonThemeData,
        TextSelectionThemeData,
        TextStyle,
        TextTheme,
        ThemeData;
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../constants.dart';

class ThemeCubit extends Cubit<ThemeData> {
  /// {@macro brightness_cubit}
  ThemeCubit() : super(baseTheme);

  static final baseTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primarySwatch: primarySwatchColor,
    primaryColor: primaryColor,
    fontFamily: "Lexend Deca",
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      elevation: 0,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.white,
      systemOverlayStyle:
          const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      backgroundColor: Colors.white,
      centerTitle: false,
      iconTheme: IconThemeData(color: blackColor, size: 20),
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w900,
        color: primaryColor,
        decorationColor: primaryColor,
      ),
    ),
    textTheme: TextTheme(
      labelSmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: blackColor,
        decorationColor: blackColor,
      ),
      labelMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: blackColor,
        decorationColor: blackColor,
      ),
      labelLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w900,
        color: blackColor,
        decorationColor: blackColor,
      ),
      titleMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: blackColor,
        decorationColor: blackColor,
      ),
      titleLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        color: primaryColor,
        decorationColor: primaryColor,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: secondaryColor,
      contentPadding: const EdgeInsets.all(8.0),
      hintStyle: const TextStyle(color: Colors.grey, fontSize: 12),
      floatingLabelStyle: TextStyle(color: blackColor),
      labelStyle: TextStyle(color: blackColor, fontSize: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.0),
        borderSide: const BorderSide(color: Colors.black12),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14.0),
        borderSide: const BorderSide(color: Colors.red),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.black12),
      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.black12),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: primaryColor, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: primaryColor, width: 1),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
          alignment: Alignment.center,
          backgroundColor: const MaterialStatePropertyAll(Colors.transparent),
          foregroundColor: MaterialStatePropertyAll(primaryColor),
          side: MaterialStatePropertyAll(
              BorderSide(color: primaryColor, width: 1)),
          textStyle: MaterialStatePropertyAll(
            TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          padding: const MaterialStatePropertyAll(EdgeInsets.zero)),
    ),
    dividerTheme: const DividerThemeData(
      color: Color.fromRGBO(234, 234, 234, 1),
      thickness: 1,
    ),
    tabBarTheme: TabBarTheme(
      dividerColor: blackColor.shade50,
      indicatorColor: primaryColor,
      unselectedLabelColor: blackColor,
      labelColor: primaryColor,
      labelStyle: const TextStyle(fontWeight: FontWeight.w700),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        textStyle: const MaterialStatePropertyAll(
          TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: MaterialStatePropertyAll(primaryColor),
        foregroundColor: const MaterialStatePropertyAll(Colors.white),
        side: MaterialStatePropertyAll(
          BorderSide(color: primaryColor),
        ),
        shape: MaterialStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: const MaterialStatePropertyAll(
          TextStyle(),
        ),
        foregroundColor: MaterialStatePropertyAll(primaryColor),
      ),
    ),
    dialogTheme: const DialogTheme(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: primaryColor,
      textTheme: ButtonTextTheme.normal,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    cardTheme: const CardTheme(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10.0)),
      ),
      surfaceTintColor: Colors.white,
      // elevation: 10,
      // shadowColor: Colors.black26,
      // shadowColor: Colors.black54,
    ),
    textSelectionTheme: TextSelectionThemeData(
      selectionColor: primaryColor,
      selectionHandleColor: primaryColor,
      cursorColor: Colors.black87,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      iconSize: 16,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: primaryColor,
      circularTrackColor: Colors.black12,
      refreshBackgroundColor: Colors.white,

    ),
  );
}
