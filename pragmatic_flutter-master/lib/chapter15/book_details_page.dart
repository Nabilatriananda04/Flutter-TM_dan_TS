import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'book.dart';

class BookDetailsPage extends StatelessWidget {
  final BookModel book;

  const BookDetailsPage({Key? key, required this.book}) : super(key: key);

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
            _buildThumbnail(volume),
            const SizedBox(height: 16),

            _buildSubtitle(volume),
            _buildAuthors(volume),
            _buildPublisher(volume),
            _buildPublishedDate(volume),

            const SizedBox(height: 16),
            _buildDescription(volume),

            const SizedBox(height: 20),
            _buildLinks(),
          ],
        ),
      ),
    );
  }

  /// ---------- Widgets ----------

  Widget _buildThumbnail(VolumeInfo volume) {
    final thumb = volume.imageLinks?.thumbnail;

    if (thumb == null || thumb.isEmpty) {
      return const SizedBox.shrink();
    }

    return Center(
      child: Image.network(
        thumb,
        height: 200,
      ),
    );
  }

  Widget _buildSubtitle(VolumeInfo volume) {
    if (volume.subtitle == null || volume.subtitle!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        volume.subtitle!,
        style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
      ),
    );
  }

  Widget _buildAuthors(VolumeInfo volume) {
    final authors = volume.authors;

    if (authors == null || authors.isEmpty) {
      return const SizedBox.shrink();
    }

    return Text(
      'Author(s): ${authors.join(", ")}',
      style: const TextStyle(fontSize: 14),
    );
  }

  Widget _buildPublisher(VolumeInfo volume) {
    if (volume.publisher == null || volume.publisher!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Text('Publisher: ${volume.publisher}');
  }

  Widget _buildPublishedDate(VolumeInfo volume) {
    if (volume.publishedDate == null || volume.publishedDate!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Text('Published: ${volume.publishedDate}');
  }

  Widget _buildDescription(VolumeInfo volume) {
    final desc = volume.description;

    if (desc == null || desc.isEmpty) {
      return const Text('Description not provided by API');
    }

    return Text(desc);
  }

  Widget _buildLinks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (book.accessInfo.webReaderLink != null &&
            book.accessInfo.webReaderLink!.isNotEmpty)
          ElevatedButton(
            onPressed: () => _launchUrl(book.accessInfo.webReaderLink!),
            child: const Text('Read Preview'),
          ),

        if (book.saleInfo.buyLink != null &&
            book.saleInfo.buyLink!.isNotEmpty)
          ElevatedButton(
            onPressed: () => _launchUrl(book.saleInfo.buyLink!),
            child: const Text('Buy Book'),
          ),
      ],
    );
  }

  void _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
