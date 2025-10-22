import 'package:weather_app/data%20model/day_fore_cast.dart';
import 'package:weather_app/data%20model/hour_forcast_model.dart';

class ForecastDay {
  final String date;
  final DayForecast day;
  final List<HourForecast> hour;

  ForecastDay({required this.date, required this.day, required this.hour});

  factory ForecastDay.fromJson(Map<String, dynamic> json) {
    var hourList = json['hour'] as List;

    List<HourForecast> hours = hourList
        .map((item) => HourForecast.fromJson(item))
        .toList();


    return ForecastDay(
      date: json['date'] ?? '',
      day: DayForecast.fromJson(json['day']),
      hour: hours,
    );
  }
}
