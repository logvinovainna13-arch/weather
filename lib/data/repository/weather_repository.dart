import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:weather1/data/models/city_model.dart';
import 'package:weather1/data/models/weather_model.dart';

class WeatherRepository {
  final Dio _dio = Dio();

  Future<List<CityModel>> searchCity(String name) async {
    final Response response = await _dio.get(
      'https://nominatim.openstreetmap.org/search',
      queryParameters: {
        "q": name,
        "format":"json",
      },
        options: Options(
          headers: {
            'User-Agent': 'weather1_flutter_app/1.0',
          },
        ),
    );
    List<dynamic> listJson = response.data;
    List<CityModel> listCityModel = [];
    listJson.forEach((json){
      listCityModel.add(CityModel.fromJson(json));
    });
    return listCityModel;
  }

  Future<WeatherModel> getTemperature(String lat, String lon) async{
    final Response response = await _dio.get(''
        'https://api.open-meteo.com/v1/forecast',
      queryParameters: {
        'latitude': lat,
        'longitude': lon,
        'current_weather': true,
      },
    );
    return WeatherModel.fromJson(response.data);
  }
}