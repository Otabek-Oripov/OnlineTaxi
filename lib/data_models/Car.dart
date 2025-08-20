class Car {
  final String model;
  final double distance;
  final double fuelCapacity;
  final double pricePerHour;
  final String? imagePath;

  Car({
    required this.model,
    required this.distance,
    required this.fuelCapacity,
    required this.pricePerHour,
    this.imagePath,
  });

  factory Car.fromMap(Map<String, dynamic> map) {
    double _toD(dynamic v) {
      if (v == null) return 0.0;
      if (v is num) return v.toDouble();               // int yoki double bo‘lsa
      if (v is String) return double.tryParse(v) ?? 0; // string bo‘lsa
      return 0.0;
    }

    return Car(
      model: (map['model'] ?? '').toString(),
      distance: _toD(map['distance']),
      fuelCapacity: _toD(map['fuelCapacity']),
      pricePerHour: _toD(map['pricePerHour']),
      imagePath: map['imagePath'] as String?,
    );
  }

  Map<String, dynamic> toMap() => {
    'model': model,
    'distance': distance,
    'fuelCapacity': fuelCapacity,
    'pricePerHour': pricePerHour,
    'imagePath': imagePath,
  };
}
