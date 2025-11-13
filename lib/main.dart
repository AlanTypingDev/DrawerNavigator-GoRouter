// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:navigation_drawer/navigator_page.dart';
import 'package:navigation_drawer/screens/home_screen.dart';
import 'package:navigation_drawer/screens/inventory_screen.dart';
import 'package:navigation_drawer/screens/orders_screens.dart';
import 'package:navigation_drawer/screens/settings_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

final _router = GoRouter(
  routes: [
    ShellRoute(
      routes: [
        GoRoute(path: "/", builder: (context, state) => HomeScreen()),
        GoRoute(
          path: "/inventory",
          builder: (context, state) => InventoryScreen(),
        ),
        GoRoute(path: "/orders", builder: (context, state) => OrdersScreen()),
        GoRoute(
          path: "/settings",
          builder: (context, state) => SettingsScreen(),
        ),
      ],
      builder: (context, state, child) => NavigatorPage(child: child),
    ),
  ],
);

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ThemeData.dark(),
    );
  }
}
