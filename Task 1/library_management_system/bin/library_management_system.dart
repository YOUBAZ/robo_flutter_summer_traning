import 'dart:io';

import 'package:library_management_system/library_manager.dart';
import 'package:library_management_system/models/ebook.dart';
import 'package:library_management_system/models/printed_book.dart';

void main() {
  final library = LibraryManager();

  var isRunning = true;

  while (isRunning) {
    _printMenu();

    stdout.write('Choose an option: ');
    final choice = stdin.readLineSync()?.trim();

    switch (choice) {
      case '1':
        _addBook(library);
        break;

      case '2':
        _removeBook(library);
        break;

      case '3':
        _borrowBook(library);
        break;

      case '4':
        _returnBook(library);
        break;

      case '5':
        library.displayBookTitles();
        break;

      case '6':
        library.displayAllDetails();
        break;

      case '0':
        isRunning = false;
        print('Goodbye!');
        break;

      default:
        print('Invalid option. Please try again.');
    }
  }
}

void _printMenu() {
  print('\n===== Library Management System =====');
  print('1. Add a book');
  print('2. Remove a book');
  print('3. Borrow a book');
  print('4. Return a book');
  print('5. Display all book titles');
  print('6. Display complete book details');
  print('0. Exit');
}

void _addBook(LibraryManager library) {
  print('\nSelect the book type:');
  print('1. EBook');
  print('2. Printed book');

  stdout.write('Book type: ');
  final type = stdin.readLineSync()?.trim();

  if (type != '1' && type != '2') {
    print('Invalid book type.');
    return;
  }

  final title = _readRequiredText('Title: ');
  final author = _readRequiredText('Author: ');
  final pageCount = _readPositiveInt('Page count: ');

  if (type == '1') {
    final fileSize = _readPositiveDouble('File size in MB: ');

    final book = EBook(
      title: title,
      author: author,
      pageCount: pageCount,
      fileSizeMB: fileSize,
    );

    library.addBook(book);
  } else {
    final weight = _readPositiveDouble('Weight in grams: ');

    final book = PrintedBook(
      title: title,
      author: author,
      pageCount: pageCount,
      weightInGrams: weight,
    );

    library.addBook(book);
  }
}

void _removeBook(LibraryManager library) {
  if (library.isEmpty) {
    print('The library is empty.');
    return;
  }

  library.displayBookTitles();

  final bookNumber = _readPositiveInt('Enter the book number to remove: ');
  library.removeBook(bookNumber - 1);
}

void _borrowBook(LibraryManager library) {
  if (library.isEmpty) {
    print('The library is empty.');
    return;
  }

  library.displayBookTitles();

  final bookNumber = _readPositiveInt('Enter the book number to borrow: ');
  library.borrowBook(bookNumber - 1);
}

void _returnBook(LibraryManager library) {
  if (library.isEmpty) {
    print('The library is empty.');
    return;
  }

  library.displayBookTitles();

  final bookNumber = _readPositiveInt('Enter the book number to return: ');
  library.returnBook(bookNumber - 1);
}

String _readRequiredText(String prompt) {
  while (true) {
    stdout.write(prompt);
    final value = stdin.readLineSync()?.trim() ?? '';

    if (value.isNotEmpty) {
      return value;
    }

    print('This value cannot be empty.');
  }
}

int _readPositiveInt(String prompt) {
  while (true) {
    stdout.write(prompt);
    final input = stdin.readLineSync()?.trim();
    final value = int.tryParse(input ?? '');

    if (value != null && value > 0) {
      return value;
    }

    print('Enter a positive whole number.');
  }
}

double _readPositiveDouble(String prompt) {
  while (true) {
    stdout.write(prompt);
    final input = stdin.readLineSync()?.trim();
    final value = double.tryParse(input ?? '');

    if (value != null && value > 0) {
      return value;
    }

    print('Enter a positive number.');
  }
}
