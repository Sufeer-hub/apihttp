import 'package:apihttp/view/current_time.dart';
import 'package:apihttp/view/my_posts.dart';
import 'package:apihttp/view/productlist_view.dart';
import 'package:apihttp/view/todolist_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Clockkk());
  }
}
