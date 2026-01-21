import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config.dart';

void main() {
  runApp(const BooksApp());
}

/// Chapter 12 – Fetching Books Data using API KEY
class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BooksHomePage(),
    );
  }
}

class BooksHomePage extends StatefulWidget {
  const BooksHomePage({super.key});

  @override
  State<BooksHomePage> createState() => _BooksHomePageState();
}

class _BooksHomePageState extends State<BooksHomePage> {
  /// ✅ Null-safe
  String booksResponse = "Loading...";

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    final url = Uri.parse(
      "https://www.googleapis.com/books/v1/volumes"
      "?q=flutter"
      "&key=$googleBooksApiKey",
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        setState(() {
          booksResponse =
              const JsonEncoder.withIndent('  ').convert(decoded);
        });
      } else {
        setState(() {
          booksResponse = "Failed: ${response.statusCode}";
        });
      }
    } catch (e) {
      setState(() {
        booksResponse = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chapter 12 – Google Books API"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Text(
          booksResponse,
          style: const TextStyle(fontSize: 12),
        ),
      ),
    );
  }
}
