import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/modles/weather_modle.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'http://api.weatherapi.com/v1';
  final String apiKey = "cd1816c001fc47398f125337251106";

  WeatherService({required this.dio});
  Future<WeatherModle>getCurrentWeather({required String cityName}) async {
    try {
      Response response = await dio
          .get("$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1");

      WeatherModle weatherModle = WeatherModle.fromJson(response.data);
      return weatherModle;
    } on DioException catch (e) {
      final String errMessage = e.response?.data["error"]['message'] ??
          "OPPS there was an error,try later";
      throw Exception(errMessage);
    } catch (e) {
      log(e.toString());
      throw Exception("OPPS there was an error,try later");
      
    }
  }
}
