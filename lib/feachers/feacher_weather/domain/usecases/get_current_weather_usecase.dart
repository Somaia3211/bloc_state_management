import 'package:bloc_clean/core/resources/data_state.dart';
import 'package:bloc_clean/core/usecase/use_case.dart';

import '../entities/current_city_entities.dart';
import '../repository/weather_repository.dart';

class GetCurrentWeatherUseCase implements UseCase<DataState<CurrentCityEntites>,String>{
  WeatherRepository weatherRepository;

  GetCurrentWeatherUseCase(this.weatherRepository);

  @override
  Future<DataState<CurrentCityEntites>> call(String param) {
    // TODO: implement call
    return weatherRepository.fetchCurrentWeatherData(param);
  }

}