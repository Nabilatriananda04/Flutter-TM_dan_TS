class BookModel {
  final VolumeInfo volumeInfo;
  final AccessInfo accessInfo;
  final SaleInfo saleInfo;

  BookModel({
    required this.volumeInfo,
    required this.accessInfo,
    required this.saleInfo,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    return BookModel(
      volumeInfo: VolumeInfo.fromJson(json['volumeInfo'] ?? {}),
      accessInfo: AccessInfo.fromJson(json['accessInfo'] ?? {}),
      saleInfo: SaleInfo.fromJson(json['saleInfo'] ?? {}),
    );
  }
}

/// ================= VOLUME INFO =================
class VolumeInfo {
  final String title;
  final String? subtitle;
  final String? description;
  final List<String>? authors;
  final ImageLinks? imageLinks;
  final String? publisher;
  final String? publishedDate;

  VolumeInfo({
    required this.title,
    this.subtitle,
    this.description,
    this.authors,
    this.imageLinks,
    this.publisher,
    this.publishedDate,
  });

  factory VolumeInfo.fromJson(Map<String, dynamic> json) {
    return VolumeInfo(
      title: json['title'] ?? 'No Title',
      subtitle: json['subtitle'],
      description: json['description'],
      authors: (json['authors'] as List?)?.cast<String>(),
      imageLinks: json['imageLinks'] != null
          ? ImageLinks.fromJson(json['imageLinks'])
          : null,
      publisher: json['publisher'],
      publishedDate: json['publishedDate'],
    );
  }
}

/// ================= IMAGE LINKS =================
class ImageLinks {
  final String? smallThumbnail;
  final String? thumbnail;

  ImageLinks({
    this.smallThumbnail,
    this.thumbnail,
  });

  factory ImageLinks.fromJson(Map<String, dynamic> json) {
    return ImageLinks(
      smallThumbnail: json['smallThumbnail'],
      thumbnail: json['thumbnail'],
    );
  }
}

/// ================= ACCESS INFO =================
class AccessInfo {
  final String? webReaderLink;

  AccessInfo({this.webReaderLink});

  factory AccessInfo.fromJson(Map<String, dynamic> json) {
    return AccessInfo(
      webReaderLink: json['webReaderLink'],
    );
  }
}

/// ================= SALE INFO =================
class SaleInfo {
  final String? saleability;
  final String? buyLink;

  SaleInfo({
    this.saleability,
    this.buyLink,
  });

  factory SaleInfo.fromJson(Map<String, dynamic> json) {
    return SaleInfo(
      saleability: json['saleability'],
      buyLink: json['buyLink'],
    );
  }
}
