import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrdersScreen extends StatelessWidget {
  final List<Map<String, dynamic>> products;
  final Map<String, int> quantities;
  final Function(String name) onRemove;

  const OrdersScreen({
    super.key,
    required this.products,
    required this.quantities,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final cartItems =
    products.where((p) => (quantities[p["name"]] ?? 0) > 0).toList();

    final totalItems =
    quantities.values.fold<int>(0, (sum, qty) => sum + qty);

    final total = cartItems.fold<double>(0, (sum, item) {
      final qty = quantities[item["name"]] ?? 0;
      final price = (item["price"] as num).toDouble();
      return sum + (price * qty);
    });

    // 🛒 EMPTY CART UI
    if (cartItems.isEmpty) {
      return SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/icons/illustration-empty-cart.svg",
              width: 200,
              height: 200,
            ),
            const SizedBox(height: 16),
            const Text(
              "Your cart is empty 🛒",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Add items to get started",
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        // HEADER
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Text(
                "Your Cart ($totalItems)",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        // ITEMS LIST
        Expanded(
          child: ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final item = cartItems[index];
              final name = item["name"];
              final qty = quantities[name] ?? 0;
              final price = (item["price"] as num).toDouble();
              final itemTotal = qty * price;

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(10),

                  // IMAGE
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      item["image"] ?? '',
                      width: 55,
                      height: 55,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported),
                    ),
                  ),

                  // NAME + PRICE
                  title: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(
                    "${qty}x @₹$price   ₹$itemTotal",
                    style: const TextStyle(color: Colors.grey),
                  ),

                  // REMOVE BUTTON
                  trailing: IconButton(
                    onPressed: () {
                      HapticFeedback.lightImpact();
                      onRemove(name);
                    },
                    icon: SvgPicture.asset(
                      "assets/icons/icon-remove-item.svg",
                      width: 22,
                      height: 22,
                      colorFilter: const ColorFilter.mode(
                        Colors.red,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // CARBON NEUTRAL
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/icons/icon-carbon-neutral.svg",
                width: 22,
                height: 22,
              ),
              const SizedBox(width: 10),
              const Text(
                "This is a carbon-neutral delivery",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),

        // TOTAL + BUTTON
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
              ),
            ],
          ),
          child: Column(
            children: [
              // TOTAL
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Order Total",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "₹${total.toStringAsFixed(0)}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    HapticFeedback.lightImpact();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Order Placed Successfully 🎉"),
                      ),
                    );
                  },
                  child: const Text(
                    "Confirm Order",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}