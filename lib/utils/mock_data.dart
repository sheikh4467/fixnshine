import '../models/models.dart';

class MockData {
  static List<CarService> services = [
    CarService(id: '1', name: 'Basic Car Wash', description: 'Exterior wash and interior vacuuming.', price: 25.0, imageUrl: 'wash'),
    CarService(id: '2', name: 'Premium Detailing', description: 'Deep clean, wax, polish, and interior detailing.', price: 150.0, imageUrl: 'detail'),
    CarService(id: '3', name: 'Paint Protection Film', description: 'High-quality PPF application for front bumper.', price: 499.0, imageUrl: 'ppf'),
    CarService(id: '4', name: 'Ceramic Coating', description: 'Long-lasting gloss and protection.', price: 299.0, imageUrl: 'ceramic'),
  ];

  static List<Order> orders = [
    Order(id: '#FX102', serviceName: 'Premium Detailing', date: 'Oct 24, 2026', status: 'In Progress'),
    Order(id: '#FX101', serviceName: 'Basic Car Wash', date: 'Oct 20, 2026', status: 'Completed'),
    Order(id: '#FX103', serviceName: 'Ceramic Coating', date: 'Nov 02, 2026', status: 'Pending'),
  ];

  static List<Warranty> warranties = [
    Warranty(serviceName: 'Ceramic Coating', expiryDate: 'Nov 02, 2028'),
    Warranty(serviceName: 'Paint Protection Film', expiryDate: 'May 15, 2031'),
  ];
}