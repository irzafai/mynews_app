import 'package:flutter/material.dart';
import 'package:quran_app/controller/news_controller.dart';
import 'package:quran_app/screens/news_screens.dart';
import 'package:get/get.dart';
import 'package:quran_app/splash/splash_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final NewsController c = Get.put(NewsController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => GetMaterialApp(
        title: 'Quran App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: c.isTheme.value ? ThemeMode.dark : ThemeMode.light,
        home: SplashScreen(),
      ),
    );
  }
}
