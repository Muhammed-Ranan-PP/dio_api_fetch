import 'package:dio_api/bloc/product_bloc.dart';
import 'package:dio_api/screens/home_screen.dart';
import 'package:dio_api/service/product_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=>ProductBloc(ProductService()),child: MaterialApp(
     debugShowCheckedModeBanner: false,
     home: HomeScreen(),
    ),);
  }
}
