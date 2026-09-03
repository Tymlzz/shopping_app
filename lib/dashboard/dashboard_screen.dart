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

  bool isDarkMode = false;

  //  CART
  final Map<String, int> quantities = {};

  //  ORDER HISTORY
  final List<Map<String, dynamic>> orderHistory = [];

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

  //  CART UPDATE
  void updateCart(String name, int value) {
    setState(() {
      if (value <= 0) {
        quantities.remove(name);
      } else {
        quantities[name] = value;
      }
    });
  }

  //  REMOVE ITEM
  void removeItem(String name) {
    setState(() {
      quantities.remove(name);
    });
  }

  // THEME
  void toggleTheme(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  //  PLACE ORDER (SAVE HISTORY)
  void placeOrder() {
    final cartItems = products
        .where((p) => (quantities[p["name"]] ?? 0) > 0)
        .toList();

    if (cartItems.isEmpty) return;

    final order = {
      "date": DateTime.now().toString(),
      "items": cartItems.map((item) {
        return {
          "name": item["name"],
          "qty": quantities[item["name"]],
          "price": item["price"],
          "image": item["image"],
        };
      }).toList(),
    };

    setState(() {
      orderHistory.add(order);
      quantities.clear();
    });
  }

  void _onTap(int index) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = isDarkMode ? ThemeData.dark() : ThemeData.light();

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
        onPlaceOrder: placeOrder,
      ),
      ProfileScreen(
        isDarkMode: isDarkMode,
        onToggleTheme: toggleTheme,
        orders: orderHistory,
      ),
    ];

    return Theme(
      data: theme,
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
          onTap: _onTap,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Orders"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
    );
  }
}