import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'pages/expense_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // INIT HIVE (WAJIB UNTUK WEB)
  await Hive.initFlutter();

  // OPEN BOX
  await Hive.openBox('expenses');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Expense Tracker',
      debugShowCheckedModeBanner: false,

      // 🌗 AUTO DARK MODE
      themeMode: ThemeMode.system,

      // ☀ LIGHT THEME
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),

        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),

        cardTheme: const CardThemeData(
          elevation: 2,
        ),

        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          elevation: 4,
        ),
      ),

      // 🌙 DARK THEME
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),

        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),

        cardTheme: const CardThemeData(
          elevation: 2,
        ),

        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          elevation: 4,
        ),
      ),

      home: const ExpensePage(),
    );
  }
}
