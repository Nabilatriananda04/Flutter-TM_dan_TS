import 'package:flutter/material.dart';
import 'theme_prefs.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final isDark = await ThemePrefs.getTheme();
  runApp(BooksApp(isDark: isDark));
}

class BooksApp extends StatefulWidget {
  final bool isDark;

  const BooksApp({super.key, required this.isDark});

  @override
  State<BooksApp> createState() => _BooksAppState();
}

class _BooksAppState extends State<BooksApp> {
  late bool isDarkTheme;

  @override
  void initState() {
    super.initState();
    isDarkTheme = widget.isDark;
  }

  Future<void> toggleTheme() async {
    setState(() {
      isDarkTheme = !isDarkTheme;
    });
    await ThemePrefs.setTheme(isDarkTheme);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(useMaterial3: true),
      darkTheme: ThemeData.dark(useMaterial3: true),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Books Listing'),
          actions: [
            IconButton(
              icon: Icon(
                isDarkTheme ? Icons.dark_mode : Icons.light_mode,
              ),
              onPressed: toggleTheme,
            ),
          ],
        ),
        body: const Center(
          child: Text(
            'Theme persisted using SharedPreferences',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
