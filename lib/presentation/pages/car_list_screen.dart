import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onlinetaxi/data_models/Car.dart';
import 'package:onlinetaxi/presentation/Block/car_state.dart';
import 'package:onlinetaxi/presentation/Block/cars_block.dart';
import 'package:onlinetaxi/presentation/widgets/car_card.dart';

class CarListScreen extends StatelessWidget {
  static String id = "CarListScreen";
  CarListScreen({super.key});


  final List<String> carImages = [
    "assets/images/TOYOTA.png",
    "assets/images/gelik.png",
    "assets/images/oqtoyota.png",
    "assets/images/president.png",
    "assets/images/malibu.png",
    "assets/images/m5.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Choose Your Car",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: BlocBuilder<CarBloc, CarState>(
        builder: (context, state) {
          if (state is CarsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is CarsLoaded) {
            return ListView.builder(
              itemCount: state.cars.length,
              itemBuilder: (context, index) {
                final imagePath = carImages[index % carImages.length];
                return CarCard(car: state.cars[index], imagePath: imagePath);
              },
            );
          } else if (state is CarsError) {
            return Center(child: Text("error : ${state.message}"));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

