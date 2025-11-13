// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NavigatorPage extends StatefulWidget {
  final Widget child;
  const NavigatorPage({required this.child, super.key});

  @override
  State<NavigatorPage> createState() => _NavigatorPageState();
}

class _NavigatorPageState extends State<NavigatorPage> {
  int currentIndex = 0;

  final List<NavigationItem> items = [
    NavigationItem(
      label: Text("Home"),
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
    ),
    NavigationItem(
      label: Text("Inventory"),
      icon: Icon(Icons.inventory_2_outlined),
      selectedIcon: Icon(Icons.inventory_2),
    ),
    NavigationItem(
      label: Text("Orders"),
      icon: Icon(Icons.receipt_long_outlined),
      selectedIcon: Icon(Icons.receipt),
    ),
    NavigationItem(
      label: Text("Settings"),
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
    ),
  ];

  final List<String> routes = ["/", "/inventory", "/orders", "/settings"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: widget.child,
      endDrawer: NavigationDrawer(
        selectedIndex: currentIndex,
        onDestinationSelected: (int index) {
          setState(() {
            currentIndex = index;
          });
          context.go(routes[index]);
        },
        children: items
            .map(
              (NavigationItem item) => NavigationDrawerDestination(
                icon: item.icon,
                label: item.label,
                selectedIcon: item.selectedIcon,
              ),
            )
            .toList(),
      ),
    );
  }
}

class NavigationItem {
  final Widget label;
  final Widget icon;
  final Widget selectedIcon;
  NavigationItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });
}
