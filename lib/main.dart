import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxlearn/GetX_State_Screens/Api/Api_Screen1.dart';
import 'package:getxlearn/GetX_State_Screens/counter_Exp.dart';
import 'package:getxlearn/Local/Local_Support_Language.dart';
import 'package:getxlearn/Screen/Screen2.dart';
import 'package:getxlearn/Screen/home1.dart';
import 'package:getxlearn/Theme/Dark_Theme.dart';
import 'package:getxlearn/Theme/Light_Theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',

      debugShowCheckedModeBanner: false,
      theme: LightMode,
      darkTheme: DarkMode,
      locale: Locale("en","US"),// default value
      translations: myLanguagesLocal(),// class which contain values
      fallbackLocale: Locale("en","US"),// if select local and something happen. so it return to this. as a backup

      home: ApiRegisterScreen(),

      // getPages: [
      //   GetPage(name: "/", page: ()=>Home1Screen()),
      //   GetPage(name: "/Screen2", page: ()=>Screen2())
      // ],
    );
  }
}

