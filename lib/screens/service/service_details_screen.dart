import 'package:flutter/material.dart';
import '../../models/models.dart';
import '../../widgets/custom_widgets.dart';
import 'booking_screen.dart';

class ServiceDetailsScreen extends StatelessWidget {
  final CarService service;

  const ServiceDetailsScreen({Key? key, required this.service}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(service.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.blue[100], borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.car_repair, size: 100, color: Colors.blueAccent),
            ),
            const SizedBox(height: 20),
            Text(service.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('\$${service.price}', style: const TextStyle(fontSize: 20, color: Colors.green, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(service.description, style: const TextStyle(fontSize: 16, color: Colors.black87)),
            const Spacer(),
            PrimaryButton(
              text: 'Book Now',
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BookingScreen(service: service))),
            ),
          ],
        ),
      ),
    );
  }
}