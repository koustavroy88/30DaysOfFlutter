
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTheme {
  static ThemeData get lightTheme => ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: false,
        fontFamily: GoogleFonts.poppins().fontFamily,
        appBarTheme: AppBarTheme(
          color: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
          )
        ));

  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
      );

  // colors
  static Color creamColor = Color(0xffff5f5f5);
  static Color darkBluishColor = Color(0xff403b58);


}

