import 'package:flutter/material.dart';

class Weather {
  String cityName;
  double temperature;
  double humidity;
  String condition;
  double windSpeed;

  Weather({
    required this.cityName, required this.condition, required this.humidity, required this.temperature, required this.windSpeed
  });

  factory Weather.fromJson(Map<String, dynamic> json){
    return Weather(
        cityName: json['name'],
        condition: json['weather'][0]['description'],
        humidity: json['main']['humidity'].toDouble(),
        temperature: json['main']['temp'].toDouble(),
        windSpeed: json['wind']['speed'].toDouble());
  }
}



