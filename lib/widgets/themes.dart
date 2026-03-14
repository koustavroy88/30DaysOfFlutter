
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velocity_x/velocity_x.dart';

class MyTheme {
  static ThemeData get lightTheme => ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: false,
        fontFamily: GoogleFonts.poppins().fontFamily,
        cardColor: Colors.white,
        canvasColor: creamColor,
        floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: darkBluishColor,
        ),
        colorScheme: ColorScheme.fromSeed(
        seedColor: darkBluishColor,
        ),
        // buttonColor:darkBluishColor,
        appBarTheme: AppBarTheme(
          color: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
          )
        ));

  static ThemeData get darkTheme => ThemeData(
      fontFamily: GoogleFonts.poppins().fontFamily,
      useMaterial3: false,
      cardColor: Colors.black,
      canvasColor: darkCreamColor,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
            backgroundColor: lightBluishColor,
        ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.white,
        brightness: Brightness.dark
      ),
      appBarTheme: AppBarTheme(
        color: Colors.black,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(
          color: Colors.white,
        )
      )
      );

  // colors
  static Color creamColor = Color(0xffff5f5f5);
  static Color darkCreamColor = Vx.gray900;
  static Color darkBluishColor = Color(0xff403b58);
  static Color lightBluishColor = Vx.indigo500;


}

