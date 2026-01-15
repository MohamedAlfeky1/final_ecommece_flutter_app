

import 'package:final_project/features/splash/view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'home_nav/cart/cart_cubit.dart';
import 'home_nav/home/categories_cubit.dart';



void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CategoriesCubit()),
        BlocProvider(create: (context) => CartCubit()..getCart()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce',
      home:  Splash(),
    );
  }
}
