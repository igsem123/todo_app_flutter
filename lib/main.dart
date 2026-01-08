import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:todo_app/pages/home_page.dart';

/// Project in Flutter/Dart to practise the programming fundamental skills.
/// Uses simple UI widgets and Hive Database NOSQL to maintain off-line local data.

void main() async {
  // initialize hive
  await Hive.initFlutter();

  // open a box
  var box = await Hive.openBox('mybox');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDoApp',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown)),
    );
  }
}
