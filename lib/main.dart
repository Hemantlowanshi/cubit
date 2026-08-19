import 'package:cubit/bloc/counter/counter_bloc.dart';
import 'package:cubit/cubit/auth/authCubit.dart';
import 'package:cubit/cubit/counter/counterCubit.dart';
import 'package:cubit/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(create: (context) => CounterBloc(), child: HomePage()),
    );
  }
}

