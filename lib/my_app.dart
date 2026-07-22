import 'package:flutter/material.dart';
import 'package:flutter_api_homework/design/themes.dart';
import 'package:flutter_api_homework/pages/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppThemes.defaultTheme,
      home: HomePage()
    );
  }
}
