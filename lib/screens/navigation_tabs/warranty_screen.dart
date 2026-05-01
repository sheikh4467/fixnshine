import 'package:flutter/material.dart';
import '../../utils/mock_data.dart';

class WarrantyScreen extends StatelessWidget {
  const WarrantyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Warranty Tracker')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: MockData.warranties.length,
        itemBuilder: (context, index) {
          final warranty = MockData.warranties[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.shield, color: Colors.green, size: 40),
              title: Text(warranty.serviceName, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Expires: ${warranty.expiryDate}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}