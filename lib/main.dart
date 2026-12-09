import 'package:flutter/material.dart';
import 'constant.dart';
import 'theme_notifier.dart';
import 'ui/splash_page.dart';

void main() {
  runApp(const ItSupportApp());
}

class ItSupportApp extends StatefulWidget {
  const ItSupportApp({super.key});

  @override
  State<ItSupportApp> createState() => _ItSupportAppState();
}

class _ItSupportAppState extends State<ItSupportApp> {
  final ThemeNotifier _themeNotifier = ThemeNotifier();

  @override
  void initState() {
    super.initState();
    _themeNotifier.addListener(_updateUi);
  }

  @override
  void dispose() {
    _themeNotifier.removeListener(_updateUi);
    super.dispose();
  }

  void _updateUi() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    // NIM Genap: Biru / Indigo (Colors.indigo / Colors.blue)
    final seedColor = AppConfig.isEvenNim ? Colors.indigo : Colors.blue;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'IT Support Ticketing',
      themeMode: _themeNotifier.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: seedColor,
        brightness: Brightness.light,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 2,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: seedColor,
        brightness: Brightness.dark,
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 2,
        ),
      ),
      home: SplashPage(
        themeNotifier: _themeNotifier,
      ),
    );
  }
}
