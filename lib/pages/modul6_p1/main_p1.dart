import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme_setting.dart';
import 'page_home.dart';
import 'page_login.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences prefs = await SharedPreferences.getInstance();
  ThemeSettings.darkMode = prefs.getBool('darkMode') ?? false;
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();

  static void restartApp(BuildContext context) {
    final _MainAppState? state = context.findAncestorStateOfType<_MainAppState>();
    state?.restartApp();
  }
}

class _MainAppState extends State<MainApp> {
  Key _key = UniqueKey();

  void restartApp() {
    setState(() {
      _key = UniqueKey();
    });
  }

  bool isUser = false;

  @override
  void initState() {
    super.initState();
    _initCheck();
  }

  void _initCheck() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('isUser') != null) {
      setState(() {
        isUser = prefs.getBool('isUser')!;
      });
    }

    if (prefs.getBool('darkMode') != null) {
      setState(() {
        ThemeSettings.darkMode = prefs.getBool('darkMode')!;
      });
    }

    print('load Theme = ${ThemeSettings.darkMode}');
  }

  @override
  Widget build(BuildContext context) {
    return ReloadApp(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        key: _key,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: ThemeSettings.darkMode ? ThemeMode.dark : ThemeMode.light,
        title: "Praktikum ke 6",
        home: SplashScreen(isUser: isUser),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  final bool isUser;
  const SplashScreen({super.key, required this.isUser});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
            builder: (c) =>
                widget.isUser ? const HomePage() : const LoginPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Load App...'),
      ),
    );
  }
}
