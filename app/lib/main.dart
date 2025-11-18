import 'package:cba/service/InitService.dart';
import 'package:cba/view/HomeView.dart';
import 'package:flutter/material.dart';

void main() {
  InitService.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'College Bookmarker App',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: const Color.fromARGB(255, 0, 81, 255)),
          useMaterial3: true,
          scaffoldBackgroundColor: const Color.fromARGB(255, 71, 71, 71)),
      home: const MyHomePage(title: 'Home Page'),
    );
  }
}
