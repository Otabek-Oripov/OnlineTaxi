import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onlinetaxi/injection.dart';
import 'package:onlinetaxi/presentation/Block/car_event.dart';
import 'package:onlinetaxi/presentation/Block/cars_block.dart';
import 'package:onlinetaxi/presentation/pages/MapDetailPage.dart';
import 'package:onlinetaxi/presentation/pages/OnboardPage.dart';
import 'package:onlinetaxi/firebase_options.dart';
import 'package:onlinetaxi/presentation/pages/car_detail.dart';
import 'package:onlinetaxi/presentation/pages/car_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform );
  initInjection();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:  (_)=>getIt<CarBloc>()..add(LoadCars()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
      
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: Onboardpage(),
        routes: {
          Onboardpage.id:(context) => Onboardpage(),
          CarListScreen.id:(context) => CarListScreen(),
        },
      ),
    );
  }
}
