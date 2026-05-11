import 'package:evely/core/resourse/colorsmanger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Thememanger {
  static final ThemeData light = ThemeData(
    
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: ColorsManger.whiteBlue,
        foregroundColor: ColorsManger.Blue,
        titleTextStyle: GoogleFonts.roboto(
            fontSize: 18.sp,
            color: ColorsManger.Blue,
            fontWeight: FontWeight.w400),
      ),
      cardTheme: const CardTheme(),
      colorScheme: ColorScheme.fromSeed(
        seedColor: ColorsManger.Blue,
        secondary: Colors.white,
        onSecondary: ColorsManger.whiteBlue,
        primary: ColorsManger.whiteBlue,
        onPrimary: ColorsManger.Blue,
      ),
      primaryColor: ColorsManger.Blue,
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ColorsManger.Blue, // ← لون الزر نفسه
        foregroundColor: ColorsManger.whiteBlue,
        shape: StadiumBorder(
          side: BorderSide(color: ColorsManger.whiteBlue, width: 4),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: ColorsManger.whiteBlue,
        unselectedItemColor: ColorsManger.whiteBlue,
        type: BottomNavigationBarType.fixed,
        backgroundColor: ColorsManger.Blue,
        elevation: 0,
      ),
      bottomAppBarTheme: const BottomAppBarTheme(
          color: ColorsManger.Blue,
          elevation: 16,
          shape: CircularNotchedRectangle()),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: REdgeInsets.symmetric(vertical: 16),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          side: const BorderSide(
            color: ColorsManger.Blue,
            width: 1,
          ),
        ),
      ),
      scaffoldBackgroundColor: ColorsManger.whiteBlue,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            padding: REdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r)),
            backgroundColor: ColorsManger.Blue,
            foregroundColor: ColorsManger.whiteBlue,
            textStyle: GoogleFonts.inter(
                fontSize: 20.sp,
                fontWeight: FontWeight.w500,
                color: ColorsManger.whiteBlue)),
      ),
      textTheme: TextTheme(
          titleSmall: GoogleFonts.inter(
              fontSize: 20.sp,
              color: ColorsManger.Blue,
              fontWeight: FontWeight.bold),
          headlineMedium: GoogleFonts.inter(
              fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.blue),
          headlineLarge: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 24.sp,
              color: ColorsManger.whiteBlue),
          headlineSmall: GoogleFonts.inter(
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              color: ColorsManger.whiteBlue),
          bodySmall: GoogleFonts.inter(
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
              color: ColorsManger.black)
            
              ));

  static final ThemeData dark = ThemeData();
}
