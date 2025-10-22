import 'package:weather_app/data%20model/condition_model.dart';

class DayForecast {
  final double maxtempC;
  final double mintempC;
  final ConditionModel condition;

  DayForecast({
    required this.maxtempC,
    required this.mintempC,
    required this.condition,
  });

  factory DayForecast.fromJson(Map<String, dynamic> json) {
    return DayForecast(
      maxtempC: (json['maxtemp_c'] as num?)?.toDouble() ?? 0.0,
      mintempC: (json['mintemp_c'] as num?)?.toDouble() ?? 0.0,
      condition: ConditionModel.fromJson(json['condition']),
    );
  }
}