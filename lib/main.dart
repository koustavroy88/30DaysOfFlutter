import 'package:flutter/material.dart';
import 'package:flutter_catalog/core/store.dart';
import 'package:flutter_catalog/pages/cart_page.dart';
import 'package:flutter_catalog/pages/home_page.dart';
import 'package:flutter_catalog/pages/login_page.dart';
import 'package:flutter_catalog/widgets/themes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:velocity_x/velocity_x.dart';

import 'utils/routes.dart';

void main(){
  runApp(VxState(
      store: MyStore(),
      child: MyApp(),
      ),
      );
}

class MyApp extends StatelessWidget {
  
  final int days = 30;
  final String name = 'Coder';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
      themeMode: ThemeMode.system,
      theme: MyTheme.lightTheme,
      darkTheme: MyTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: MyRoutes.homeRoute,
      routes: {
        "/": (context)=>LogInPage(),
        MyRoutes.homeRoute: (context)=>HomePage(),
        MyRoutes.loginRoute: (context)=>LogInPage(),
        MyRoutes.cartRoute: (context)=>CartPage(),
      },
    );
  }
}