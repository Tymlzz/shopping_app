import 'package:flutter/material.dart';

class MyOrdersScreen extends StatelessWidget {
  final List<Map<String, dynamic>> orders;

  const MyOrdersScreen({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No Orders Yet")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("My Orders")),

      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, i) {
          final order = orders[i];
          final items = order["items"];

          double total = 0;

          for (var item in items) {
            total += item["price"] * item["qty"];
          }

          return Card(
            margin: const EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Text(
                    "Order ${i + 1} - ₹${total.toStringAsFixed(0)}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const Divider(),

                  ...items.map<Widget>((item) {
                    return ListTile(
                      leading: Image.asset(
                        item["image"],
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text(item["name"]),
                      subtitle: Text("${item["qty"]} x ₹${item["price"]}"),
                    );
                  }).toList(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}