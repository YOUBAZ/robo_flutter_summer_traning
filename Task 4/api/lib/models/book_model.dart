class Book {
  final int number;
  final String title;
  final int pages;
  final String cover;
  const Book({
    required this.number,
    required this.title,
    required this.pages,
    required this.cover,
  });
  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      number: json['number'] ?? 0,
      title: json['title'] ?? 'Unknown Title',
      pages: json['pages'] ?? 0,
      cover: json['cover'] ?? '',
    );
  }
}
