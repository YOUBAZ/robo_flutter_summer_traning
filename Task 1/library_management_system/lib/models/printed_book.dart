import 'book.dart';

class PrintedBook extends Book {
  final double weightInGrams; // in grams
  PrintedBook({
    required super.title,
    required super.author,
    required super.pageCount,
    required this.weightInGrams,
  });
  @override
  void displayDetails() {
    super.displayDetails();
    print('Weight: ${weightInGrams}g');
  }

  @override
  String toString() {
    return 'Printed Book: $title by $author — $availabilityStatus — ${weightInGrams}g';
  }
}
