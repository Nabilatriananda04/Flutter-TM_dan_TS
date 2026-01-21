import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../config.dart';
import 'book.dart';
import 'book_details_page.dart';
import 'booktile.dart';

void main() => runApp(const BooksApp());

class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BooksListing(),
    );
  }
}

Future<List<BookModel>> makeHttpCall() async {
  final url =
      'https://www.googleapis.com/books/v1/volumes'
      '?q=python+coding'
      '&printType=books'
      '&maxResults=20'
      '&key=$YOUR_API_KEY';

  final response = await http.get(Uri.parse(url));
  final data = json.decode(response.body);

  final List items = data['items'] ?? [];

  return items.map((e) => BookModel.fromJson(e)).toList();
}

class BooksListing extends StatefulWidget {
  const BooksListing({super.key});

  @override
  State<BooksListing> createState() => _BooksListingState();
}

class _BooksListingState extends State<BooksListing> {
  List<BookModel> books = [];

  @override
  void initState() {
    super.initState();
    fetchBooks();
  }

  Future<void> fetchBooks() async {
    final result = await makeHttpCall();
    setState(() => books = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Books Listing')),
      body: ListView.builder(
        itemCount: books.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            child: BookTile(bookModelObj: books[index]),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BookDetailsPage(book: books[index]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
