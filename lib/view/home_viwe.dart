import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Widgets/info_body.dart';
import 'package:weather_app/view/search_page.dart';

import '../cubits/get_weather_cubit/get_weather_cubit.dart';
import '../cubits/get_weather_cubit/get_weather_states.dart';

class HomeViwe extends StatelessWidget {
  const HomeViwe({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "Weather App",
          textDirection: TextDirection.rtl,
          style: TextStyle(fontSize: 33, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SearchPage()),
              );
            },
            icon: Icon(
              Icons.search,
              size: 25,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is NoWeatherState) {
            return NoInfoBody();
          } else if (state is WeatherLoededState) {
            return InfoBody(weather: state.weatherModle);
          } else if (state is WeatherFailureState) {
            return Center(
              child: Text(
                state.errMessage,
                style: TextStyle(fontSize: 20, color: Colors.red),
                textAlign: TextAlign.center,
              ),
            );
          } else {
            return Center(
              child: Text(
                "Unexpected error occurred",
                style: TextStyle(fontSize: 18, color: Colors.orange),
              ),
            );
          }
        },
      ),
    );
  }
}
