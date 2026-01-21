class Book {
  final String title;
  final List<String> authors;
  final String? thumbnail;

  Book({
    required this.title,
    required this.authors,
    this.thumbnail,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? 'No Title',
      authors: (json['authors'] as List?)?.cast<String>() ?? [],
      thumbnail: json['imageLinks']?['thumbnail'],
    );
  }
}
