import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Widgets/info_body.dart';
import 'package:weather_app/modles/weather_modle.dart';
import 'package:weather_app/services/weather_service.dart';

import '../cubits/get_weather_cubit/get_weather_cubit.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.orange,
          title: Text(
            "Search A City",
            textDirection: TextDirection.rtl,
            style: TextStyle(fontSize: 33, color: Colors.white),
          )),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: TextField(
                onSubmitted: (value) async {
                 var getWeatherCubit=  BlocProvider.of<GetWeatherCubit>(context);
                 getWeatherCubit.getWeather(cityName: value);
                  Navigator.pop(context);
                },
                decoration: InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 35, horizontal: 16),
                    labelText: "Search",
                    border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.orange)),
                    hintText: "Enter City Name",
                    suffixIcon:Icon(Icons.search), // ← بس شكل، مش بيعمل حاجة

                )),
          )),
    );
  }
}