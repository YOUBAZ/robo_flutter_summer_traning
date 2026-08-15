import 'package:dio/dio.dart';
import '../models/book_model.dart';

class BooksService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://potterapi-fedeperin.vercel.app',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Book>> getBooks() async {
    try {
      final response = await _dio.get('/en/books');

      final List<dynamic> data = response.data as List<dynamic>;

      final List<Book> books = data.map((item) {
        return Book.fromJson(item as Map<String, dynamic>);
      }).toList();

      return books;
    } on DioException catch (error) {
      throw Exception(
        error.response?.data?.toString() ??
            error.message ??
            'Could not fetch books',
      );
    }
  }
}
