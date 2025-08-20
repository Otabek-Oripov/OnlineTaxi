import 'package:onlinetaxi/data_models/Car.dart';

abstract class CarRepository {
  Future<List<Car>>fetchCars();
}