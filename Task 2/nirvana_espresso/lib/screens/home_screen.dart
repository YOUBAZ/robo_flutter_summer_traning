import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../data/coffee_data.dart';
import '../models/coffee.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/coffee_card.dart';

/// Catalogue screen: location header, search, promo banner, category filter
/// and the product grid.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String route = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _search = TextEditingController();

  String _category = kCategories.first;
  String _query = '';
  int _navIndex = 0;
  int _cartCount = 0;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Coffee> get _visibleCoffees {
    final String query = _query.trim().toLowerCase();
    return kCoffees.where((Coffee coffee) {
      final bool matchesCategory =
          _category == kCategories.first || coffee.category == _category;
      final bool matchesQuery = query.isEmpty ||
          coffee.name.toLowerCase().contains(query) ||
          coffee.subtitle.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void _addToCart(Coffee coffee) {
    setState(() => _cartCount++);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 1),
          content: Text('${coffee.name} added to your bag'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final List<Coffee> coffees = _visibleCoffees;

    return Scaffold(
      backgroundColor: AppColors.scaffoldDark,
      bottomNavigationBar: BottomNavBar(
        currentIndex: _navIndex,
        cartCount: _cartCount,
        onTap: (int index) => setState(() => _navIndex = index),
      ),
      body: Stack(
        children: <Widget>[
          // Lighter charcoal fading into the page background behind the header.
          const _HeaderBackdrop(),
          SafeArea(
            bottom: false,
            child: _navIndex == 0
                ? _buildCatalogue(coffees)
                : _PlaceholderTab(index: _navIndex),
          ),
        ],
      ),
    );
  }

  Widget _buildCatalogue(List<Coffee> coffees) {
    return CustomScrollView(
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
          sliver: SliverList.list(
            children: <Widget>[
              const _LocationHeader(),
              const SizedBox(height: 20),
              _SearchBar(
                controller: _search,
                onChanged: (String value) => setState(() => _query = value),
                onFilterTap: () => ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(content: Text('Filters are coming soon.')),
                  ),
              ),
              const SizedBox(height: 24),
              const _PromoBanner(),
              const SizedBox(height: 22),
              _CategoryChips(
                selected: _category,
                onSelected: (String value) => setState(() => _category = value),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        if (coffees.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptyResults(),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            sliver: SliverGrid.builder(
              itemCount: coffees.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.66,
              ),
              itemBuilder: (BuildContext context, int index) {
                final Coffee coffee = coffees[index];
                return CoffeeCard(
                  coffee: coffee,
                  onAdd: () => _addToCart(coffee),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _HeaderBackdrop extends StatelessWidget {
  const _HeaderBackdrop();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 320,
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[AppColors.darkTop, AppColors.scaffoldDark],
          ),
        ),
      ),
    );
  }
}

class _LocationHeader extends StatelessWidget {
  const _LocationHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text(
          'Location',
          style: TextStyle(fontSize: 13, color: AppColors.textMuted),
        ),
        const SizedBox(height: 4),
        Row(
          children: const <Widget>[
            Text(
              'Bilzen, Tanjungbalai',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFFDDDDDD),
              ),
            ),
            SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 20,
              color: Color(0xFFDDDDDD),
            ),
          ],
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.onFilterTap,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            textInputAction: TextInputAction.search,
            style: const TextStyle(color: Colors.white, fontSize: 15),
            cursorColor: AppColors.primary,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.darkField,
              hintText: 'Search coffee',
              hintStyle: const TextStyle(
                color: Color(0xFF989898),
                fontSize: 15,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: Colors.white,
                size: 24,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Semantics(
          button: true,
          label: 'Filters',
          child: Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: onFilterTap,
              borderRadius: BorderRadius.circular(14),
              child: const SizedBox(
                width: 54,
                height: 54,
                child: Icon(Icons.tune_rounded, color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Image.asset(
              'assets/images/promo.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: AppColors.primary),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: <Color>[Color(0x66000000), Color(0x11000000)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.promo,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Promo',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Buy one get\none FREE',
                    style: TextStyle(
                      fontSize: 30,
                      height: 1.25,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      background: Paint()..color = const Color(0xFF1B1B1B),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChips extends StatelessWidget {
  const _CategoryChips({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: kCategories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (BuildContext context, int index) {
          final String category = kCategories[index];
          final bool isSelected = category == selected;

          return GestureDetector(
            onTap: () => onSelected(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : const Color(0xFFEDEDED),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _EmptyResults extends StatelessWidget {
  const _EmptyResults();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(top: 40),
      child: Column(
        children: <Widget>[
          Icon(Icons.search_off_rounded, size: 48, color: AppColors.textMuted),
          SizedBox(height: 12),
          Text(
            'No coffee matches your search',
            style: TextStyle(color: AppColors.textMuted, fontSize: 15),
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.index});

  final int index;

  static const List<String> _titles = <String>[
    'Home',
    'Favorites',
    'My Bag',
    'Notifications',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.coffee_outlined, size: 48, color: AppColors.primary),
          const SizedBox(height: 12),
          Text(
            '${_titles[index]} is coming soon',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
