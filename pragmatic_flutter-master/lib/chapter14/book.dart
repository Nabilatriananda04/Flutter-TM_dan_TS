class BookModel {
  final VolumeInfo volumeInfo;
  final AccessInfo? accessInfo;
  final SaleInfo? saleInfo;

  BookModel({
    required this.volumeInfo,
    this.accessInfo,
    this.saleInfo,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      volumeInfo: VolumeInfo.fromJson(json['volumeInfo']),
      accessInfo: json['accessInfo'] != null
          ? AccessInfo.fromJson(json['accessInfo'])
          : null,
      saleInfo: json['saleInfo'] != null
          ? SaleInfo.fromJson(json['saleInfo'])
          : null,
    );
  }
}

class VolumeInfo {
  final String title;
  final String description;
  final List<String> authors;
  final String thumbnail;

  VolumeInfo({
    required this.title,
    required this.description,
    required this.authors,
    required this.thumbnail,
  });

  factory VolumeInfo.fromJson(Map<String, dynamic> json) {
    return VolumeInfo(
      title: json['title'] ?? 'No Title',
      description: json['description'] ?? 'No description available.',
      authors: (json['authors'] as List?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      thumbnail: json['imageLinks'] != null
          ? (json['imageLinks']['thumbnail'] ?? '')
          : '',
    );
  }
}

class AccessInfo {
  final String webReaderLink;

  AccessInfo({required this.webReaderLink});

  factory AccessInfo.fromJson(Map<String, dynamic> json) {
    return AccessInfo(
      webReaderLink: json['webReaderLink'] ?? '',
    );
  }
}

class SaleInfo {
  final String buyLink;

  SaleInfo({required this.buyLink});

  factory SaleInfo.fromJson(Map<String, dynamic> json) {
    return SaleInfo(
      buyLink: json['buyLink'] ?? '',
    );
  }
}
