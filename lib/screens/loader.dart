import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(25, 29, 48, 0.99),
      body: Center(
        child: LoadingAnimationWidget.fourRotatingDots(
          color: Colors.green,
          size: 50,
        ),
      ),
    );
  }
}
