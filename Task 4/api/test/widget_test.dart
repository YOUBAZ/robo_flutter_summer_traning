import 'package:api/cubit/books_cubit.dart';
import 'package:api/models/book_model.dart';
import 'package:api/screens/books_screen.dart';
import 'package:api/services/books_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeBooksService extends BooksService {
  @override
  Future<List<Book>> getBooks() async => const [];
}

void main() {
  testWidgets('displays the books screen', (WidgetTester tester) async {
    final cubit = BooksCubit(FakeBooksService());
    addTearDown(cubit.close);

    await cubit.getBooks();

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider.value(value: cubit, child: const BooksScreen()),
      ),
    );

    expect(find.text('Harry Potter Books'), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });
}
