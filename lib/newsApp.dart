import 'package:flutter/material.dart';
import 'package:flutter_news_app/newsHome.dart';

class NewsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Новостной экран',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromARGB(255, 128, 25, 146),
        scaffoldBackgroundColor: const Color.fromARGB(255, 195, 215, 215),
        textTheme: TextTheme(
          titleLarge: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            fontFamily: 'Oswald-VariableFont_wght',
          ),
          bodyMedium: TextStyle(
            fontSize: 13,
            //fontStyle: FontStyle.italic,
            fontFamily: 'Oswald-VariableFont_wght',
          ),
        ),
      ),
      home: NewsHome(),
    );
  }
}
