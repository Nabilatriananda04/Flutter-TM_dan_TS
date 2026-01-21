import 'package:flutter/material.dart';
import 'themes.dart';

void main() {
  runApp(const BooksApp());
}

/// Chapter 10 – Local Theme (Flutter 3 compatible)
class BooksApp extends StatelessWidget {
  const BooksApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: defaultTheme,
      home: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.home),
          title: Text('Books Listing'),
        ),
        body: BooksListing(),
      ),
    );
  }
}

/// Demo book data (null-safe)
List<Map<String, dynamic>> bookData() {
  return [
    {
      'title': 'Book Title',
      'authors': ['Author1', 'Author2'],
      'image': 'assets/book_cover.png',
    },
    {
      'title': 'Book Title 2',
      'authors': ['Author1'],
      'image': 'assets/book_cover.png',
    },
  ];
}

class BooksListing extends StatelessWidget {
  const BooksListing({super.key});

  @override
  Widget build(BuildContext context) {
    final booksListing = bookData();

    return Theme(
      // Local theme override
      data: Theme.of(context).copyWith(
        cardColor: Colors.pinkAccent,
        textTheme: Theme.of(context).textTheme.copyWith(
          titleLarge: const TextStyle(
            fontFamily: 'Pangolin',
            fontSize: 20,
          ),
          bodyMedium: const TextStyle(
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
      child: ListView.builder(
        itemCount: booksListing.length,
        itemBuilder: (context, index) {
          final book = booksListing[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 5,
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          book['title'],
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        Text(
                          'Author(s): ${(book['authors'] as List<String>).join(", ")}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  Image.asset(
                    book['image'],
                    fit: BoxFit.fill,
                    width: 60,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
