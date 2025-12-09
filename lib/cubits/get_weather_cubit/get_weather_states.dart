
import 'package:weather_app/modles/weather_modle.dart';

class WeatherState{}

class NoWeatherState extends WeatherState{

}

class WeatherLoededState extends WeatherState{
  final WeatherModle weatherModle;
  WeatherLoededState({ required this.weatherModle});
}

class WeatherFailureState  extends WeatherState{
  final String errMessage;

  WeatherFailureState(this.errMessage);


}