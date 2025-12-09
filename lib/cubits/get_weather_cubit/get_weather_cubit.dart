import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/modles/weather_modle.dart';
import 'package:weather_app/services/weather_service.dart';

class GetWeatherCubit extends Cubit <WeatherState>{
  GetWeatherCubit(super.NoWeatherState);
   WeatherModle ?weatherModle;
  getWeather({required String cityName}) async{
   try{
     weatherModle = await WeatherService(dio: Dio())
        .getCurrentWeather(cityName: cityName);
     print('Condition from API: ${weatherModle?.weatherCondition}');

     emit(WeatherLoededState(weatherModle: weatherModle!));}
    catch(e){
     emit(WeatherFailureState(e.toString()));
    }
  }


}