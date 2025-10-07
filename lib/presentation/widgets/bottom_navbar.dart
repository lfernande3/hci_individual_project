import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/navigation_provider.dart';

/// Custom bottom navigation bar
class BottomNavbar extends StatelessWidget {
  final Function(int) onItemTapped;

  const BottomNavbar({
    super.key,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<NavigationProvider>(
      builder: (context, navigationProvider, child) {
        final items = navigationProvider.items;
        
        if (items.isEmpty) {
          return const SizedBox.shrink();
        }
        
        return BottomNavigationBar(
          currentIndex: navigationProvider.currentIndex,
          onTap: onItemTapped,
          type: BottomNavigationBarType.fixed,
          items: items.map((item) => BottomNavigationBarItem(
            icon: Icon(item.icon),
            label: item.label,
          )).toList(),
        );
      },
    );
  }
}
