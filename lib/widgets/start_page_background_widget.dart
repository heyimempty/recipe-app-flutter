import 'package:flutter/material.dart';

class StartPageBackground extends StatelessWidget {
  final String imagePath;

  const StartPageBackground({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
    );
  }
}
