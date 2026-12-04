import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_pas/routes.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'PAS Flutter Adrik PPLG 3',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: Routes.pasloginPage,
      getPages: Routes.myPages,
    );
  }
}