import 'package:bloc_clean/core/widget/main_wrapper.dart';
import 'package:bloc_clean/feachers/feacher_weather/presentation/bloc/homek_bloc.dart';
import 'package:bloc_clean/locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async{
  //inite locator(GetIt)
  setUp();
  runApp(
       MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
          providers: [
            BlocProvider(create: (_)=>locator<HomekBloc>()),
          ],
          child:  MainWrapper()
      )
  ));
}



