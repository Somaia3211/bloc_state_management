import 'package:bloc_clean/core/resources/data_state.dart';
import 'package:bloc_clean/feachers/feacher_weather/data/data_source/remote/api_provider.dart';
import 'package:bloc_clean/feachers/feacher_weather/data/models/current_city_model.dart';
import 'package:bloc_clean/feachers/feacher_weather/domain/entities/current_city_entities.dart';
import 'package:bloc_clean/feachers/feacher_weather/domain/repository/weather_repository.dart';
import 'package:dio/dio.dart';

class WeatherRepositoryImpl extends WeatherRepository{

  ApiProvider apiProvider;

  WeatherRepositoryImpl(this.apiProvider);

  @override
 Future<DataState<CurrentCityEntites>> fetchCurrentWeatherData(String cityName) async{
   try{
     Response response=await apiProvider.callCurrentWeather(cityName);
     if(response.statusCode==200){
       CurrentCityEntites currentCityEntites= CurrentCityModel.fromJson(response.data);
        return DataSuccess(currentCityEntites);
     }
     else{

        return DataFailed('something wnt wrong please try again...');
     }

   }catch(e,s){
     throw Exception('something wnt wrong plaese try again $e... $s');
    return DataFailed('something wnt wrong plaese try again... $e');

   }
  }

  
}