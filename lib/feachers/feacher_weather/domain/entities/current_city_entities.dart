import 'package:equatable/equatable.dart';

import '../../data/models/current_city_model.dart';

class CurrentCityEntites extends Equatable{
final Coord? coord;
 final List<Weather>? weather;
 final String? base;
  final Main? main;
 final int? visibility;
  final Wind? wind;
  final Rain? rain;
  final Clouds? clouds;
 final int? dt;
 final Sys? sys;
final  int? timezone;
 final int? id;
 final String? name;
 final int? cod;


CurrentCityEntites({
      this.coord,
      this.weather,
      this.base,
      this.main,
      this.visibility,
      this.wind,
      this.rain,
      this.clouds,
      this.dt,
      this.sys,
      this.timezone,
      this.id,
      this.name,
      this.cod});

  @override
  // TODO: implement props
  List<Object?> get props=> [
    cod,name,id,timezone,sys, dt,clouds,rain,
    wind,visibility,main,base,weather,coord
  ];

}