import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      {"id": "#A123", "status": "En proceso", "amount": 1200},
      {"id": "#A124", "status": "Completado", "amount": 860},
      {"id": "#A125", "status": "Pendiente", "amount": 450},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Pedidos")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: orders.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (_, i) {
          final order = orders[i];
          return ListTile(
            leading: const Icon(Icons.receipt_long),
            title: Text("Pedido ${order["id"]}"),
            subtitle: Text("Estado: ${order["status"]}"),
            trailing: Text("\$${order["amount"]}"),
          );
        },
      ),
    );
  }
}
