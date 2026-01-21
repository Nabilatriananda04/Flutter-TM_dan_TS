import 'package:flutter/material.dart';
import 'book.dart';

class BookTile extends StatelessWidget {
  final BookModel bookModelObj;

  const BookTile({Key? key, required this.bookModelObj}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final volume = bookModelObj.volumeInfo;
    final thumb = volume.imageLinks?.thumbnail;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: ListTile(
        leading: thumb != null && thumb.isNotEmpty
            ? Image.network(thumb, width: 50)
            : const Icon(Icons.book),

        title: Text(volume.title),

        subtitle: volume.authors != null && volume.authors!.isNotEmpty
            ? Text(volume.authors!.join(', '))
            : const Text('Unknown Author'),
      ),
    );
  }
}
