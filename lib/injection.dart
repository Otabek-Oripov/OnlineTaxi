import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:onlinetaxi/data_models/datasources/firebase_car_data_sources.dart';
import 'package:onlinetaxi/data_models/repositories/car_repository_impl.dart';
import 'package:onlinetaxi/domain/repositories/car_repostories.dart';
import 'package:onlinetaxi/domain/usercases/get_cars.dart';
import 'package:onlinetaxi/presentation/Block/cars_block.dart';

GetIt getIt = GetIt.instance;

void initInjection() {
  try {
    getIt.registerLazySingleton<FirebaseFirestore>(() =>
    FirebaseFirestore.instance);

    getIt.registerLazySingleton<FirebaseCarDataSource>(() =>
        FirebaseCarDataSource(firestore: getIt<FirebaseFirestore>())
    );
    getIt.registerLazySingleton<CarRepository>(() =>
        CarRepositoryImpl(getIt<FirebaseCarDataSource>())
    );
    getIt.registerLazySingleton<GetCars>(() =>
        GetCars(
            getIt<CarRepository>())
    );
    getIt.registerFactory(()=>CarBloc(getCars: getIt<GetCars>()));
}
catch(e){
    throw e;
  }
}
