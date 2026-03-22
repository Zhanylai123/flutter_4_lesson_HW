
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
        colorSchemeSeed: Colors.tealAccent,
        scaffoldBackgroundColor: const Color.fromARGB(255, 194, 242, 253),
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.bold ),
          bodyMedium: TextStyle(fontSize: 13),

        ),
      ),
      home: NewsHome(),
    );
  }
}