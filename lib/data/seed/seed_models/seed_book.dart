class SeedBook {
  final String titleAr;
  final String titlePs;
  final String author;
  final List<SeedChapter> chapters;

  const SeedBook({
    required this.titleAr,
    required this.titlePs,
    required this.author,
    required this.chapters,
  });

  factory SeedBook.fromJson(
    Map<String, dynamic> json,
  ) {
    return SeedBook(
      titleAr: json['titleAr'] as String,
      titlePs: json['titlePs'] as String,
      author: json['author'] as String,
      chapters: (json['chapters'] as List)
          .map(
            (e) => SeedChapter.fromJson(e),
          )
          .toList(),
    );
  }
}