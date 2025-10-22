import 'package:weather_app/data%20model/condition_model.dart';

class CurrentModel {
  double temp_c;
  double feelslike_c;
  ConditionModel condition;
  double wind_kph;
  int avghumidity;
  CurrentModel({
    required this.temp_c,
    required this.feelslike_c,
    required this.condition,
    required this.wind_kph,
    required this.avghumidity,
  });

  factory CurrentModel.fromJson(Map<String, dynamic> json) {
    return CurrentModel(
      temp_c: json['temp_c'],
      feelslike_c: json['feelslike_c'],
      wind_kph: json["wind_kph"],
      condition: ConditionModel.fromJson(json["condition"]),
      avghumidity: json["humidity"],
    );
  }
}
