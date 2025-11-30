import 'package:dio/dio.dart';
import '../../../../../core/utils/constants.dart';

class ApiProvider{
  Dio dio=Dio();
  String apiKey=Constants.apikey;

  // current weather data
   Future<dynamic> callCurrentWeather(String cityName) async {
    var response= await dio.get('https://api.openweathermap.org/data/2.5/weather?q=herat&appid=84dfac477183f109524d30c49deb7cc7',
     /* queryParameters: {
        'q':cityName,
        'appid':apiKey,
        //'units':'metric'
      }
      ${Constants.baseUrl}/data/2.5/weather
      */
    );

    return response;

  }
}