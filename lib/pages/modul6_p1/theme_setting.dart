import 'package:flutter/material.dart';

class ThemeSettings {
  static bool darkMode = false;
}

class ReloadApp extends StatefulWidget {
  final Widget child;
  const ReloadApp({super.key, required this.child});

  static _ReloadAppState? of(BuildContext context) =>
      context.findAncestorStateOfType<_ReloadAppState>();

  @override
  State<ReloadApp> createState() => _ReloadAppState();
}

class _ReloadAppState extends State<ReloadApp> {
  void rebuild() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
