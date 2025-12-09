import 'package:flutter/material.dart';
import 'package:weather_app/modles/weather_modle.dart';
import 'package:weather_app/view/search_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/get_weather_cubit/get_weather_cubit.dart';

class InfoBody extends StatelessWidget {
  const InfoBody({super.key, required this.weather});
  final WeatherModle weather;
  @override
  Widget build(BuildContext context) {
    WeatherModle weatherModle = BlocProvider.of<GetWeatherCubit>(context).weatherModle!;

    return Container(
      height: double.infinity,
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF2196F3), Color(0xFFBBDEFB)]))
      ,child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weatherModle.cityName,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 32,
            ),
          ),
          Text(
            "Updated at ${weatherModle.date.hour}:${weatherModle.date.minute.toString().padLeft(2, '0')}",
            style: TextStyle(
              fontSize: 24,
            ),
          ),
          const SizedBox(
            height: 32,
          ),
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.network(
                   "https:${weatherModle.image!}",
                  ),
                Text(
                    weatherModle.temp.toString(),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 35,
                    ),
                  ),
            Column(
                    children: [
                      Text(
                        "MaxTemp: ${weatherModle.maxTemp.round()}",
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                      Text(
                        "MinTemp: ${weatherModle.minTemp.round()}",
                        style: TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),

              ],
            ),
          ),
          const SizedBox(
            height: 32,
          ),
          Text(
            weatherModle.weatherCondition,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 32,
            ),
          ),
        ],
      ),
    );
  }
}

class NoInfoBody extends StatelessWidget {
  const NoInfoBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      child: Center(
          child: Text(
        "There is no weather start searching now 🔍",
        style: TextStyle(fontSize: 25, color: Colors.black),
        textAlign: TextAlign.center,
      )),
    );
  }
}
