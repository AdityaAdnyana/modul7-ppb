import 'package:flutter/material.dart';
import 'package:jurnal_modul_7/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jurnal Modul 7',
      theme: ThemeData(),
      home: HomePage(),
    );
  }
}
