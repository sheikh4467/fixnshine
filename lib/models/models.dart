class CarService {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl; 

  CarService({required this.id, required this.name, required this.description, required this.price, required this.imageUrl});
}

class Order {
  final String id;
  final String serviceName;
  final String date;
  final String status;

  Order({required this.id, required this.serviceName, required this.date, required this.status});
}

class Warranty {
  final String serviceName;
  final String expiryDate;

  Warranty({required this.serviceName, required this.expiryDate});
}