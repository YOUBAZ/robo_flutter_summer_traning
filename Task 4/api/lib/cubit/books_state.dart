import '../models/book_model.dart';

abstract class BooksState {
  const BooksState();
}

class BooksInitial extends BooksState {
  const BooksInitial();
}

class BooksLoading extends BooksState {
  const BooksLoading();
}

class BooksSuccess extends BooksState {
  final List<Book> books;

  const BooksSuccess(this.books);
}

class BooksError extends BooksState {
  final String message;

  const BooksError(this.message);
}
