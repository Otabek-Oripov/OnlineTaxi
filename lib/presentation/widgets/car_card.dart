import 'package:flutter/material.dart';
import 'package:onlinetaxi/presentation/pages/car_detail.dart';

import '../../data_models/Car.dart';

class CarCard extends StatelessWidget {
  final Car car;
  final String imagePath;

  const CarCard({super.key, required this.car, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CarDetail(car: car)),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Color(0xffF3F3F3),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 5),
          ],
        ),
        child: Column(
          children: [
            Image.asset(imagePath, height: 120), // ← dinamik rasm
            Text(
              car.model,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset('assets/images/gps.png', height: 25),
                    SizedBox(width: 5),
                    Text('${car.distance.toStringAsFixed(0)}km'),
                    SizedBox(width: 15),
                    Image.asset('assets/images/fuel.png', height: 25),
                    SizedBox(width: 2),
                    Text('${car.fuelCapacity.toStringAsFixed(0)}L'),
                  ],
                ),
                Text(
                  '\$${car.pricePerHour.toStringAsFixed(2)}/h',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

