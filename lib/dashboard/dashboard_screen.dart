import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_screen.dart';
import 'orders_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String username;

  const DashboardScreen({super.key, required this.username});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  // 🌙 DARK MODE STATE
  bool isDarkMode = false;

  // 🛒 CART
  final Map<String, int> quantities = {};

  // 🍰 PRODUCTS
  final List<Map<String, dynamic>> products = [
    {"name": "Baklava", "image": "assets/images/products/baklava.jpg", "price": 150},
    {"name": "Brownie", "image": "assets/images/products/brownie.jpg", "price": 120},
    {"name": "Cake", "image": "assets/images/products/cake.jpg", "price": 300},
    {"name": "Creme Brulee", "image": "assets/images/products/creme-brulee.jpg", "price": 250},
    {"name": "Macaron", "image": "assets/images/products/macaron.jpg", "price": 200},
    {"name": "Meringue", "image": "assets/images/products/meringue.jpg", "price": 180},
    {"name": "Panna Cotta", "image": "assets/images/products/panna-cotta.jpg", "price": 220},
    {"name": "Tiramisu", "image": "assets/images/products/tiramisu.jpg", "price": 280},
    {"name": "Waffle", "image": "assets/images/products/waffle.jpg", "price": 160},
  ];

  // UPDATE CART
  void updateCart(String name, int value) {
    setState(() {
      if (value <= 0) {
        quantities.remove(name);
      } else {
        quantities[name] = value;
      }
    });
  }

  // REMOVE ITEM
  void removeItem(String name) {
    setState(() {
      quantities.remove(name);
    });
  }

  // NAVIGATION
  void _onItemTapped(int index) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedIndex = index;
    });
  }

  // 🌙 TOGGLE THEME
  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeData = isDarkMode ? ThemeData.dark() : ThemeData.light();

    final screens = [
      HomeScreen(
        products: products,
        quantities: quantities,
        onCartUpdate: updateCart,
      ),
      OrdersScreen(
        products: products,
        quantities: quantities,
        onRemove: removeItem,
      ),
      ProfileScreen(
        isDarkMode: isDarkMode,
        onToggleTheme: toggleTheme,
      ),
    ];

    return Theme(
      data: themeData,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Welcome ${widget.username}"),
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),

        body: screens[_selectedIndex],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.red,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart),
              label: "Orders",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}