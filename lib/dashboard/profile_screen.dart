import 'package:flutter/material.dart';
import 'my_orders_screen.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onToggleTheme;
  final List<Map<String, dynamic>> orders;

  const ProfileScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.orders,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 30),

          //  PROFILE
          const CircleAvatar(
            radius: 50,
            child: Icon(Icons.person, size: 50),
          ),

          const SizedBox(height: 10),

          Text(
            "Guest User",
            style: theme.textTheme.titleMedium,
          ),

          const SizedBox(height: 20),
          const Divider(),

          // ORDERS
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text("My Orders"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MyOrdersScreen(orders: widget.orders),
                ),
              );
            },
          ),

          // FAVORITES
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text("Favorites"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Favorites")),
              );
            },
          ),

          // ADDRESS
          ListTile(
            leading: const Icon(Icons.location_on),
            title: const Text("My Address"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Address")),
              );
            },
          ),

          // SETTINGS
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _openSettings(context);
            },
          ),

          const Divider(),

          // DARK MODE SWITCH
          SwitchListTile(
            title: const Text("Dark Mode"),
            secondary: const Icon(Icons.dark_mode),
            value: widget.isDarkMode,
            onChanged: widget.onToggleTheme,
          ),
        ],
      ),
    );
  }

  // SETTINGS BOTTOM SHEET
  void _openSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text("Settings"),
            ),
            const Divider(),

            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text("Privacy Policy"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("About App"),
              onTap: () {},
            ),
          ],
        );
      },
    );
  }
}