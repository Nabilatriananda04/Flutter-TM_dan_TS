import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config.dart';
import 'book.dart';
import 'book_details_page.dart';
import 'booktile.dart';
import 'page_not_found.dart';

/// Chapter15: The Second Page - BookDetails Widget
void main() {
  runApp(const BooksApp());
}

class BooksApp extends StatelessWidget {
  const BooksApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: generateRoute,
    );
  }
}

/// ================= ROUTING =================
Route<dynamic> generateRoute(RouteSettings settings) {
  final args = settings.arguments;

  switch (settings.name) {
    case '/':
      return MaterialPageRoute(
        builder: (_) => const BooksListing(),
      );

    case '/details':
      if (args is BookModel) {
        return MaterialPageRoute(
          builder: (_) => BookDetailsPage(book: args),
        );
      }
      return MaterialPageRoute(
        builder: (_) => PageNotFound(),
      );

    default:
      return MaterialPageRoute(
        builder: (_) => PageNotFound(),
      );
  }
}

/// ================= API CALL =================
Future<List<BookModel>> makeHttpCall() async {
  final apiKey = YOUR_API_KEY;

  final uri = Uri.parse(
    'https://www.googleapis.com/books/v1/volumes?q=python+coding&key=$apiKey',
  );

  final response = await http.get(uri);

  if (response.statusCode != 200) {
    throw Exception('Failed to load books');
  }

  final jsonObject = json.decode(response.body);
  final List items = jsonObject['items'] ?? [];

  return items.map((e) => BookModel.fromJson(e)).toList();
}

/// ================= BOOK LISTING =================
class BooksListing extends StatefulWidget {
  const BooksListing({Key? key}) : super(key: key);

  @override
  State<BooksListing> createState() => _BooksListingState();
}

class _BooksListingState extends State<BooksListing> {
  List<BookModel> booksListing = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    try {
      final response = await makeHttpCall();
      setState(() {
        booksListing = response;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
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
                  child: BookTile(
                    bookModelObj: booksListing[index],
                  ),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/details',
                      arguments: booksListing[index],
                    );
                  },
                );
              },
            ),
    );
  }
}
