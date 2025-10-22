// ignore_for_file: non_constant_identifier_names

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:weather_app/app%20config/app_config.dart';
import 'package:weather_app/data%20model/data_model.dart';

class ApiService extends ChangeNotifier {
  DataModel? datam;
  bool isloading = true;

  dataFetch(double lon, double lat) async {
    datam = await GetData(Lng: lon.toString(), lat: lat.toString());

    if (datam == null) {
      isloading = true;
    } else {
      isloading = false;
    }

    notifyListeners();
  }

  Future<DataModel> GetData({String? Lng, String? lat}) async {
    // ignore: unused_local_variable
    String location = "$lat,$Lng";
    final response = await get(
      Uri.parse("$forecastEndpoint&q=$location&days=3"),
    );
    var data = jsonDecode(response.body) as Map<String, dynamic>;
    var finalData = DataModel.fromJson(data);
    return finalData;
  }
}
