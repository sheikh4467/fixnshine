import 'package:flutter/material.dart';
import 'warranty_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), automaticallyImplyLeading: false),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
          const SizedBox(height: 10),
          const Center(child: Text('John Doe', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          const Center(child: Text('john.doe@example.com', style: TextStyle(color: Colors.grey))),
          const SizedBox(height: 30),
          ListTile(leading: const Icon(Icons.directions_car), title: const Text('Saved Vehicles'), trailing: const Icon(Icons.arrow_forward_ios), onTap: (){}),
          ListTile(
              leading: const Icon(Icons.verified_user),
              title: const Text('Warranty Tracker'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const WarrantyScreen()))
          ),
          ListTile(leading: const Icon(Icons.settings), title: const Text('Settings'), trailing: const Icon(Icons.arrow_forward_ios), onTap: (){}),
          ListTile(leading: const Icon(Icons.logout, color: Colors.red), title: const Text('Logout', style: TextStyle(color: Colors.red)), onTap: (){}),
        ],
      ),
    );
  }
}