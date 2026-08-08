import '../models/coffee.dart';

/// Static catalogue backing the home screen. In a real app this would come
/// from an API or a local database.
const List<String> kCategories = <String>[
  'All Coffee',
  'Machiato',
  'Latte',
  'Americano',
  'Cappuccino',
];

const List<Coffee> kCoffees = <Coffee>[
  Coffee(
    name: 'Caffe Mocha',
    subtitle: 'Deep Foam',
    category: 'Latte',
    price: 4.53,
    rating: 4.8,
    image: 'assets/images/caffe_mocha.jpg',
  ),
  Coffee(
    name: 'Flat White',
    subtitle: 'Espresso',
    category: 'Machiato',
    price: 3.53,
    rating: 4.8,
    image: 'assets/images/flat_white.jpg',
  ),
  Coffee(
    name: 'Mocha Fusi',
    subtitle: 'Ice/Hot',
    category: 'Latte',
    price: 7.53,
    rating: 4.8,
    image: 'assets/images/iced_coffee.jpg',
  ),
  Coffee(
    name: 'Cappuccino',
    subtitle: 'Deep Foam',
    category: 'Cappuccino',
    price: 5.53,
    rating: 4.9,
    image: 'assets/images/cappuccino.jpg',
  ),
  Coffee(
    name: 'Caffe Latte',
    subtitle: 'Steamed Milk',
    category: 'Latte',
    price: 4.20,
    rating: 4.7,
    image: 'assets/images/latte.jpg',
  ),
  Coffee(
    name: 'Americano',
    subtitle: 'Black Coffee',
    category: 'Americano',
    price: 3.10,
    rating: 4.6,
    image: 'assets/images/americano.jpg',
  ),
  Coffee(
    name: 'Machiato',
    subtitle: 'Caramel Drizzle',
    category: 'Machiato',
    price: 4.80,
    rating: 4.8,
    image: 'assets/images/macchiato.jpg',
  ),
  Coffee(
    name: 'Espresso',
    subtitle: 'Double Shot',
    category: 'Americano',
    price: 2.90,
    rating: 4.5,
    image: 'assets/images/espresso.jpg',
  ),
];
