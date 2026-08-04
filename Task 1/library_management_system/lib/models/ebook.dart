import 'book.dart';

class EBook extends Book {
  final double fileSizeMB; // in MB

  EBook({
    required super.title,
    required super.author,
    required super.pageCount,
    required this.fileSizeMB,
  });
  @override
  void displayDetails() {
    super.displayDetails();
    print('File Size: ${fileSizeMB}MB');
  }

  @override
  String toString() {
    return 'EBook: $title by $author — ' '$availabilityStatus — $fileSizeMB MB';
  }
}
