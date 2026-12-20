import 'package:flutter/material.dart';
import '../widgets/start_page_background_widget.dart';
import '../widgets/start_page_text_column_widget.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          StartPageBackground(imagePath: 'assets/images/login_background.png'),
          StartPageTextColumn(
            text: const Text(
              "Help your path to health goals with happiness",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 30, color: Colors.white),
            ),
            onLoginPressed: () => Navigator.pushNamed(context, '/login'),
            onCreateAccountPressed: () =>
                Navigator.pushNamed(context, '/create_account'),
          ),
        ],
      ),
    );
  }
}
