import 'package:flutter/material.dart';
import 'bookmodel.dart';

class BookTile extends StatelessWidget {
  final Book book;

  const BookTile({Key? key, required this.book}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: book.thumbnail != null
            ? Image.network(
                book.thumbnail!,
                width: 50,
                fit: BoxFit.cover,
              )
            : const Icon(Icons.book),
        title: Text(book.title),
        subtitle: Text(
          book.authors.isNotEmpty
              ? book.authors.join(', ')
              : 'Unknown author',
        ),
      ),
    );
  }
}
