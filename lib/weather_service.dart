import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:weather_app/models/weather.dart';

class WeatherService{
  final apiKey= '931a3896bed7b2a66375b661b2784d7b';

  Future<Weather> getWeather(String cityName) async{
    final url =Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric'
    );

    final response = await http.get(url);

    if(response.statusCode == 200){
      return Weather.fromJson(jsonDecode(response.body));
    }
    else {
      throw Exception('City not found');
    }
  }

}