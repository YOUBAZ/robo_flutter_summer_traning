class Book {
  final String title;
  final String author;
  final int pageCount;
  bool _isBorrowed = false;
  Book({
    required this.title,
    required this.author,
    required this.pageCount,
  });
  bool get isBorrowed => _isBorrowed;
  String get availabilityStatus => _isBorrowed ? 'Borrowed' : 'Available';
  void borrowBook() {
    if (_isBorrowed) {
      print('The book "$title" is already borrowed.');
      return;
    }
    _isBorrowed = true;
    print('You have borrowed the book "$title".');
  }

  void returnBook() {
    if (_isBorrowed) {
      _isBorrowed = false;
      print('You have returned the book "$title".');
    } else {
      print('The book "$title" is already available.');
      return;
    }
  }

  void displayDetails() {
    print('Title: $title');
    print('Author: $author');
    print('Page Count: $pageCount');
    print('Availability: $availabilityStatus');
  }

  @override
  String toString() {
    return '$title by $author — $availabilityStatus';
  }
}
