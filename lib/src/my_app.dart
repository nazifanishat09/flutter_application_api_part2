import 'package:flutter/material.dart';
import 'package:flutter_application_api_part2/src/pages/login_screen.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
     
      home:LoginScreen() ,
    );
  }
}