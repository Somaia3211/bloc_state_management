import 'package:bloc_clean/core/resources/data_state.dart';
import 'package:bloc_clean/feachers/feacher_weather/domain/entities/current_city_entities.dart';

abstract class WeatherRepository{

  Future<DataState<CurrentCityEntites>>fetchCurrentWeatherData(String cityName);


}