import 'package:flutter/material.dart';
import '../../utils/mock_data.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Orders'), automaticallyImplyLeading: false),
      body: ListView.builder(
        itemCount: MockData.orders.length,
        itemBuilder: (context, index) {
          final order = MockData.orders[index];
          Color statusColor = order.status == 'Completed' ? Colors.green : (order.status == 'Pending' ? Colors.orange : Colors.blue);
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.receipt, size: 40),
              title: Text(order.serviceName, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${order.date} • ${order.id}'),
              trailing: Chip(
                label: Text(order.status, style: const TextStyle(color: Colors.white, fontSize: 12)),
                backgroundColor: statusColor,
              ),
            ),
          );
        },
      ),
    );
  }
}