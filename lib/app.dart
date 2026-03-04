import 'package:color_app/features/presentation/screens/color_app_screen.dart';
import 'package:flutter/material.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: ColorAppScreen());
  }
}
