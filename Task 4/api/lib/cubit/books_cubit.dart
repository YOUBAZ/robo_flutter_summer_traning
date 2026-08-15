import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/books_service.dart';
import 'books_state.dart';

class BooksCubit extends Cubit<BooksState> {
  final BooksService booksService;

  BooksCubit(this.booksService) : super(const BooksInitial());

  Future<void> getBooks() async {
    emit(const BooksLoading());

    try {
      final books = await booksService.getBooks();
      emit(BooksSuccess(books));
    } catch (error) {
      emit(BooksError(error.toString()));
    }
  }
}
