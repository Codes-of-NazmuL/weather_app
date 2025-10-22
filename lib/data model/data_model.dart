import 'package:weather_app/data%20model/current_model.dart';
import 'package:weather_app/data%20model/fore_cast_model.dart';
import 'package:weather_app/data%20model/location_model.dart';

class DataModel {
  final LocationModel location;
  final CurrentModel current;
  final Forecast forecast;
  DataModel({
    required this.location,
    required this.current,
    required this.forecast,
  });

  factory DataModel.fromJson(Map<String, dynamic> json) {
    return DataModel(
      location: LocationModel.fromjson(json["location"]),
      current: CurrentModel.fromJson(json["current"]),
      forecast: Forecast.fromJson(json["forecast"]),
    );
  }
}
