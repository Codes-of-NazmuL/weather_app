import 'package:weather_app/data%20model/condition_model.dart';

class HourForecast {
  final String time;
  final double tempC;
  final ConditionModel condition;
  final double windKph;
  final int humidity;

  HourForecast({
    required this.time,
    required this.tempC,
    required this.condition,
    required this.windKph,
    required this.humidity,
  });

  factory HourForecast.fromJson(Map<String, dynamic> json) {
    return HourForecast(
      time: json['time'] ?? '',
      tempC: (json['temp_c'] as num?)?.toDouble() ?? 0.0,
      condition: ConditionModel.fromJson(json['condition']),
      windKph: (json['wind_kph'] as num?)?.toDouble() ?? 0.0,
      humidity: json['humidity'] ?? 0,
    );
  }
}