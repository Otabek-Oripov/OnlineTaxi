import 'package:onlinetaxi/data_models/Car.dart';
import 'package:onlinetaxi/data_models/datasources/firebase_car_data_sources.dart';
import 'package:onlinetaxi/domain/repositories/car_repostories.dart';

class CarRepositoryImpl implements CarRepository{
  final FirebaseCarDataSource dataSource;

  CarRepositoryImpl(this.dataSource);

  Future<List<Car>>fetchCars(){
    return dataSource.getCars();
  }
}