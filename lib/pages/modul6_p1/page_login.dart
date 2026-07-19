import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'page_home.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;
  final TextEditingController _email = TextEditingController();
  final TextEditingController _pass = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Login SharedPreferences"),
      ),
      body: Container(
        margin: const EdgeInsets.symmetric(horizontal: 30.0),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  const SizedBox(height: 20.0),
                  TextField(
                    controller: _email,
                    decoration: const InputDecoration(hintText: 'Email'),
                  ),
                  const SizedBox(height: 20.0),
                  TextField(
                    controller: _pass,
                    obscureText: true,
                    decoration: const InputDecoration(hintText: 'Password'),
                  ),
                  const SizedBox(height: 20.0),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.blue),
                    onPressed: () {
                      _login();
                    },
                    child: const Text(
                      "LOGIN",
                      style: TextStyle(fontSize: 20.0),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Future<void> _login() async {
    print('${_email.text}\n${_pass.text}');
    if (_email.text.isNotEmpty && _pass.text.isNotEmpty) {
      if (_email.text == 'ravin@mail.com' && _pass.text == '12345') {
        setState(() {
          _isLoading = true;
        });

        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setBool('isUser', true);

        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (c) => const HomePage()),
          );
        });
      }
    }
  }
}
