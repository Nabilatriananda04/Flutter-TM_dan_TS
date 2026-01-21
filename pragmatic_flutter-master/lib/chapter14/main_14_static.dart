// importing Dart packages
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config.dart';
import 'book.dart';
import 'book_details_page.dart';
import 'booktile.dart';

/// Chapter 14: Navigation & Routing (Static Routing)

void main() {
  runApp(const BooksApp());
}

/// Global books list (initialized safely)
List<BookModel> booksListing = [];

class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      /// Static Named Routing
      routes: {
        '/': (context) => const BooksListing(),
        '/details': (context) => BookDetailsPage(
              book: booksListing.first,
            ),
      },
    );
  }
}

/// REST API call
Future<List<BookModel>> makeHttpCall() async {
  final apiKey = YOUR_API_KEY;

  final apiEndpoint =
      'https://www.googleapis.com/books/v1/volumes?q=python+coding&key=$apiKey';

  final response = await http.get(
    Uri.parse(apiEndpoint),
    headers: {'Accept': 'application/json'},
  );

  if (response.statusCode != 200) {
    throw Exception('Failed to load books');
  }

  final jsonObject = json.decode(response.body) as Map<String, dynamic>;
  final List items = jsonObject['items'] ?? [];

  return items.map((e) => BookModel.fromJson(e)).toList();
}

class BooksListing extends StatefulWidget {
  const BooksListing({super.key});

  @override
  State<BooksListing> createState() => _BooksListingState();
}

class _BooksListingState extends State<BooksListing> {
  bool isLoading = true;

  Future<void> fetchBooks() async {
    final response = await makeHttpCall();

    setState(() {
      booksListing = response;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Books Listing'),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: booksListing.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  child: BookTile(bookModelObj: booksListing[index]),
                  onTap: () {
                    Navigator.pushNamed(context, '/details');
                  },
                );
              },
            ),
    );
  }
}
