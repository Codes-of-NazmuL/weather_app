import 'package:weather_app/data%20model/fore_cast_day_model.dart';

class Forecast {
  final List<ForecastDay> forecastday;

  Forecast({required this.forecastday});
  factory Forecast.fromJson(Map<String, dynamic> json) {
  
    var dayList = json['forecastday'] as List;
    List<ForecastDay> days =
        dayList.map((item) => ForecastDay.fromJson(item)).toList();
    return Forecast(
      forecastday: days,
    );
  }
}


class WeatherApiResponse {
  final Forecast forecast;

  WeatherApiResponse({required this.forecast});

  factory WeatherApiResponse.fromJson(Map<String, dynamic> json) {
    return WeatherApiResponse(
      forecast: Forecast.fromJson(json['forecast']),
    );
  }
}