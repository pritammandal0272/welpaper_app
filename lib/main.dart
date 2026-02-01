import 'package:flutter/material.dart';
import 'package:welpaper_app/screens/homePage.dart';

void main() {
  return runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Material(child: HomePage()),
    ),
  );
}
