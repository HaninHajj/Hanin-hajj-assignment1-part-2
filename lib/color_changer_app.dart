import 'package:assignmet_1/color_changer.dart';
import 'package:flutter/material.dart';

class ColorChangerApp extends StatelessWidget {
  const ColorChangerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color Changer',
      home: Scaffold(body: ColorChanger()),
    );
  }
}
