import 'package:flutter/material.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {"name": "Laptop HP", "stock": 12},
      {"name": "Mouse inalámbrico", "stock": 43},
      {"name": "Teclado mecánico", "stock": 8},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Inventario")),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: products.length,
        itemBuilder: (_, i) {
          final product = products[i];
          return Card(
            child: ListTile(
              title: Text(product["name"] as String),
              subtitle: Text("Stock: ${product["stock"]} unidades"),
              trailing: Icon(
                product["stock"] as int < 10
                    ? Icons.warning_amber
                    : Icons.check_circle,
                color: product["stock"] as int < 10
                    ? Colors.redAccent
                    : Colors.green,
              ),
            ),
          );
        },
      ),
    );
  }
}
