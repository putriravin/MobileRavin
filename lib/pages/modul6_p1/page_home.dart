import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:mobile_ravin/pages/modul6_p1/theme_setting.dart';
import 'package:mobile_ravin/main.dart'; 

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _switch = false;
  bool? isUser;

  void _setData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('isUser') != null) {
      setState(() {
        isUser = prefs.getBool('isUser');
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _setData();
    _switch = ThemeSettings.darkMode;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () {
              _logOut();
            },
            icon: const Icon(Icons.exit_to_app),
          )
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Selamat Datang'),
          const SizedBox(height: 20),
          const Text('Pilih Tema'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Light'),
              Switch(value: _switch, onChanged: _onChangeSwitch),
              const Text('dark')
            ],
          ),
          Text('status Login : $isUser'),
        ],
      ),
    );
  }

  void _onChangeSwitch(bool val) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _switch = !_switch;
    });
    prefs.setBool('darkMode', _switch);
    ThemeSettings.darkMode = _switch;
    ReloadApp.of(context)?.rebuild();
  }

  void _logOut() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('isUser');
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (c) => const MainApp())); // kembali ke MainApp di main.dart
  }
}
