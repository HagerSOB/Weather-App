import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/view/home_viwe.dart';

import 'cubits/get_weather_cubit/get_weather_cubit.dart';

void main() {
  runApp(const MyApp());
}
 class MyApp extends StatelessWidget {
   const MyApp({super.key});

   @override
   Widget build(BuildContext context) {
     return BlocProvider(
       create: (context)=> GetWeatherCubit(NoWeatherState()),
       child: Builder(
         builder: (context) {
           return BlocBuilder <GetWeatherCubit,WeatherState>(
             builder:(context,state){
               return MaterialApp(
               theme: ThemeData(
                   primarySwatch: getThemeColor(
                       BlocProvider.of<GetWeatherCubit>(context).weatherModle?.weatherCondition
                   )),
               debugShowCheckedModeBanner: false
               ,home:HomeViwe(),

              );}
           );
         }
       ));}


    //

 }



MaterialColor? getThemeColor(String? condition) {
  if (condition == null) return Colors.blue;

  switch (condition) {
    case 'Sunny':
    case 'Clear':
      return Colors.orange;

    default:
      return Colors.blue;
  }
}

















































/*MaterialColor getThemeColor(String ?dayCondition) {
  if(dayCondition==null)return Colors.blue;
  switch (dayCondition) {
    case 'sunny':
      return Colors.orange;
    case 'clear':
      return Colors.indigo;
    case 'partly cloudy':
      return Colors.blueGrey;
    case 'cloudy':
      return Colors.grey;
    case 'overcast':
      return Colors.blueGrey;
    case 'mist':
      return Colors.lightBlue;

    case 'patchy rain possible':
    case 'light rain':
    case 'patchy light rain':
    case 'moderate rain at times':
    case 'moderate rain':
    case 'heavy rain at times':
    case 'heavy rain':
    case 'light rain shower':
    case 'moderate or heavy rain shower':
    case 'torrential rain shower':

    case 'patchy snow possible':
    case 'patchy light snow':
    case 'light snow':
    case 'moderate snow':
    case 'heavy snow':
    case 'light snow showers':
    case 'moderate or heavy snow showers':
      return Colors.blueGrey;



    case 'thundery outbreaks possible':
    case 'patchy light rain with thunder':
    case 'moderate or heavy rain with thunder':
    case 'patchy light snow with thunder':
    case 'moderate or heavy snow with thunder':
      return Colors.deepPurple;

    case 'fog':
    case 'freezing fog':
      return Colors.brown;

    case 'blizzard':
    case 'blowing snow':
      return Colors.cyan;

    case 'patchy sleet possible':
    case 'light sleet':
    case 'moderate or heavy sleet':
    case 'light sleet showers':
    case 'moderate or heavy sleet showers':

    case 'ice pellets':
    case 'showers of ice pellets':
    case 'light showers of ice pellets':
    case 'moderate or heavy showers of ice pellets':
      return Colors.teal;


    default:
      return Colors.blue; // ✅ اللون الديفولت
  }
}*/

