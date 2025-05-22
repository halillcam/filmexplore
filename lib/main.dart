import 'package:filmexplore/colors.dart';
import 'package:filmexplore/demos/calendar_demo.dart';
import 'package:filmexplore/demos/demo_view/demo_view.dart';
import 'package:filmexplore/views/mainpage_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Filmexplore',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          useMaterial3: true,
          scaffoldBackgroundColor: ProjectColors.scaffoldBgColor,
          appBarTheme: AppBarTheme(centerTitle: true),
        ),
        home: const MainpageView());
  }
}
