import 'package:flutter/material.dart';
import 'book.dart';

class BookTile extends StatelessWidget {
  final BookModel bookModelObj;

  const BookTile({super.key, required this.bookModelObj});

  @override
  Widget build(BuildContext context) {
    final book = bookModelObj.volumeInfo;

    return Card(
      margin: const EdgeInsets.all(8),
      child: ListTile(
        leading: book.thumbnail.isNotEmpty
            ? Image.network(
                book.thumbnail,
                width: 60,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return _placeholder();
                },
              )
            : _placeholder(),
        title: Text(book.title),
        subtitle: Text(book.authors.join(', ')),
      ),
    );
  }

  Widget _placeholder() {
    return Container(
      width: 60,
      height: 90,
      color: Colors.grey.shade300,
      child: const Icon(Icons.book),
    );
  }
}
