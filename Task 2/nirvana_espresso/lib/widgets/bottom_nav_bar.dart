import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Rounded white navigation bar with a small dot under the active item.
class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartCount = 0,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartCount;

  static const List<_NavItem> _items = <_NavItem>[
    _NavItem('Home', Icons.home_rounded, Icons.home_outlined),
    _NavItem('Favorites', Icons.favorite_rounded, Icons.favorite_border_rounded),
    _NavItem('Cart', Icons.shopping_bag_rounded, Icons.shopping_bag_outlined),
    _NavItem(
      'Notifications',
      Icons.notifications_rounded,
      Icons.notifications_none_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: <BoxShadow>[
          BoxShadow(color: Color(0x14000000), blurRadius: 20, offset: Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List<Widget>.generate(_items.length, (int index) {
              final _NavItem item = _items[index];
              final bool selected = index == currentIndex;

              Widget icon = Icon(
                selected ? item.activeIcon : item.icon,
                size: 26,
                color: selected ? AppColors.primary : AppColors.textMuted,
              );

              if (index == 2 && cartCount > 0) {
                icon = Badge.count(count: cartCount, child: icon);
              }

              return Expanded(
                child: InkResponse(
                  onTap: () => onTap(index),
                  radius: 32,
                  child: Semantics(
                    button: true,
                    selected: selected,
                    label: item.label,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        icon,
                        const SizedBox(height: 6),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          height: 4,
                          width: selected ? 14 : 0,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem(this.label, this.activeIcon, this.icon);

  final String label;
  final IconData activeIcon;
  final IconData icon;
}
