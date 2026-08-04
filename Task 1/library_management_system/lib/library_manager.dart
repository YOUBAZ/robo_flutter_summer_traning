import 'models/book.dart';

class LibraryManager {
  final List<Book> _books = [];
  void addBook(Book book) {
    _books.add(book);
    print('Book "${book.title}" added to the library.');
  }

  bool removeBook(int index) {
    final book = getBook(index);
    if (book == null) {
      print('Invalid index.');
      return false;
    }
    if (book.isBorrowed) {
      print('Cannot remove "${book.title}" as it is currently borrowed.');
      return false;
    }
    if (index < 0 || index >= _books.length) {
      print('Invalid index.');
      return false;
    }
    var removedBook = _books.removeAt(index);
    print('Book "${removedBook.title}" removed from the library.');
    return true;
  }

  void displayBookTitles() {
    if (_books.isEmpty) {
      print('No books in the library.');
      return;
    }
    print('\nBooks in the library:');
    for (var i = 0; i < _books.length; i++) {
      var book = _books[i];
      print('${i + 1}. ${book.title} — ${book.availabilityStatus}');
    }
  }

  void displayAllDetails() {
    if (_books.isEmpty) {
      print('No books in the library.');
      return;
    }
    for (var i = 0; i < _books.length; i++) {
      var book = _books[i];
      book.displayDetails();
      print('---');
    }
  }

  bool borrowBook(int index) {
    final book = getBook(index);
    if (book == null) {
      print('Invalid index.');
      return false;
    }
    final wasAvailable = !book.isBorrowed;
    book.borrowBook();
    return wasAvailable;
  }

  bool returnBook(int index) {
    final book = getBook(index);
    if (book == null) {
      print('Invalid index.');
      return false;
    }
    final wasBorrowed = book.isBorrowed;
    book.returnBook();
    return wasBorrowed;
  }

  Book? getBook(int index) {
    if (index < 0 || index >= _books.length) {
      print('Invalid index.');
      return null;
    }
    return _books[index];
  }

  bool get isEmpty => _books.isEmpty;
  int get bookCount => _books.length;
}
