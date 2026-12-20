import 'package:flutter/material.dart';
import 'primary_button_widget.dart';

class StartPageTextColumn extends StatelessWidget {
  final Text text;
  final VoidCallback onLoginPressed;
  final VoidCallback onCreateAccountPressed;

  const StartPageTextColumn({
    super.key,
    required this.text,
    required this.onLoginPressed,
    required this.onCreateAccountPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 60.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 42.0),
              child: text,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: 250,
              child: PrimaryButton(text: 'Login', onPressed: onLoginPressed),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: onCreateAccountPressed,
              child: const Text(
                "Create New Account",
                style: TextStyle(fontSize: 22, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
