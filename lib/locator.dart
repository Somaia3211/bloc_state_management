import 'package:bloc_clean/feachers/feacher_weather/data/data_source/remote/api_provider.dart';
import 'package:bloc_clean/feachers/feacher_weather/data/repository/weather_repositoryImpl.dart';
import 'package:bloc_clean/feachers/feacher_weather/domain/repository/weather_repository.dart';
import 'package:bloc_clean/feachers/feacher_weather/domain/usecases/get_current_weather_usecase.dart';
import 'package:bloc_clean/feachers/feacher_weather/presentation/bloc/homek_bloc.dart';
import 'package:get_it/get_it.dart';

GetIt locator=GetIt.instance;

setUp(){
  locator.registerSingleton<ApiProvider>(ApiProvider());


  //reposity
  locator.registerSingleton<WeatherRepository>(WeatherRepositoryImpl(locator()));


  //UseCase
  locator.registerSingleton<GetCurrentWeatherUseCase>(GetCurrentWeatherUseCase(locator()));


  //Bloc
  locator.registerSingleton<HomekBloc>(HomekBloc(locator()));
}