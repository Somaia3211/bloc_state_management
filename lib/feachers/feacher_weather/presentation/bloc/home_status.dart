import 'package:bloc_clean/feachers/feacher_weather/domain/entities/current_city_entities.dart';

abstract class CwStatus{}


//3 state (loading, completed, error)
class CwLoading extends CwStatus{

}
class CwCompleted extends CwStatus{
CurrentCityEntites currentCityEntites;

CwCompleted(this.currentCityEntites);
}
class CwError extends CwStatus{
  final String message;

  CwError(this.message);
}