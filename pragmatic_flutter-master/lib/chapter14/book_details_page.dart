import 'package:flutter/material.dart';
import 'book.dart';

class BookDetailsPage extends StatelessWidget {
  final BookModel book;

  const BookDetailsPage({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final volume = book.volumeInfo;

    return Scaffold(
      appBar: AppBar(
        title: Text(volume.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // COVER
            Center(
              child: volume.thumbnail.isNotEmpty
                  ? Image.network(
                      volume.thumbnail,
                      height: 220,
                      fit: BoxFit.cover,
                    )
                  : _placeholder(),
            ),

            const SizedBox(height: 20),

            // TITLE
            Text(
              volume.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            // AUTHORS
            Text(
              volume.authors.isNotEmpty
                  ? 'Authors: ${volume.authors.join(', ')}'
                  : 'Authors: Unknown',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 16),

            // DESCRIPTION
            Text(
              volume.description,
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      height: 220,
      width: 150,
      color: Colors.grey.shade300,
      child: const Icon(Icons.book, size: 80),
    );
  }
}
