import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/start_page.dart';
import 'pages/login_page.dart';
import 'pages/create_account_page.dart';
import 'pages/home_page.dart';
import 'pages/search_page.dart';
import 'pages/liked_page.dart';
import 'pages/create_recipe_page.dart';
import 'pages/user_page.dart';

const backgroundColor = Color(0xFF70B9BE);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  final prefs = await SharedPreferences.getInstance();

  runApp(CulinaryApp(prefs: prefs));
}

class CulinaryApp extends StatelessWidget {
  final SharedPreferences prefs;

  const CulinaryApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/home',
      routes: {
        '/': (context) => StartPage(),
        '/login': (context) => LoginPage(prefs: prefs),
        '/create_account': (context) => CreateAccountPage(prefs: prefs),
        '/home': (context) => HomePage(prefs: prefs),
        '/search': (context) => SearchPage(),
        '/liked': (context) => const LikedPage(),
        '/create_recipe': (context) => const CreateRecipePage(),
        '/user': (context) => UserPage(prefs: prefs)
      },
      theme: ThemeData(
        textTheme: GoogleFonts.arOneSansTextTheme(
          Theme.of(context).textTheme,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: backgroundColor),
        useMaterial3: true,
      ),
    );
  }
}
