import 'package:onlinetaxi/data_models/Car.dart';
import 'package:onlinetaxi/domain/repositories/car_repostories.dart';

class GetCars{
  final CarRepository repository;
  GetCars(this.repository);
  Future<List<Car>> call()async{
  return await repository.fetchCars();
  }
}