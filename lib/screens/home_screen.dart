import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:weather_app/app%20config/app_config.dart';
import 'package:weather_app/services/api_service.dart';
import 'package:weather_app/services/location_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Position? locdata;
  @override
  void initState() {
    super.initState();
    Consumer2<ApiService, LocationService>(
      builder: (context, value, value2, child) {
        value2.fetchLox();
        locdata = value2.currentPosition!;
        return Text('');
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final DateFormat foramtter = DateFormat('d MMMM');
    final String formattedDate = foramtter.format(now);

    return Scaffold(
      backgroundColor: bgcolor,
      body: Consumer2<ApiService, LocationService>(
        builder: (context, api, location, child) {
          location.fetchLox();
          if (location.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          } else {
            api.dataFetch(
              location.currentPosition!.longitude,
              location.currentPosition!.latitude,
            );
            if (api.isloading) {
              return Center(
                child: Text(
                  "Loading from API",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              );
            } else {
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: ListView(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Color(0xff091322),
                            child: Center(
                              child: Image.asset(
                                "assets/images/icons.png",
                                height: 20,
                                width: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Center(
                        child: Text(
                          "${api.datam!.location.name}, ${api.datam!.location.country}",
                          style: TextStyle(color: Colors.white, fontSize: 24),
                        ),
                      ),
                      Center(
                        child: Text(
                          "Today, $formattedDate",
                          style: TextStyle(color: Colors.white60),
                        ),
                      ),
                      SizedBox(height: 20),
                      Center(
                        child: Image.network(
                          "http:${api.datam!.current.condition.icon}",
                          height: 120,
                          width: 240,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(height: 30),
                      Center(
                        child: Text(
                          " ${api.datam!.current.feelslike_c.toInt().toString()}°",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 60,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      Center(
                        child: Text(
                          api.datam!.current.condition.text,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 55),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    "Temp",
                                    style: TextStyle(color: Colors.white60),
                                  ),
                                  Text(
                                    "${api.datam!.current.temp_c.toInt()}°",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    "Wind",
                                    style: TextStyle(color: Colors.white60),
                                  ),
                                  Text(
                                    "${api.datam!.current.wind_kph.toInt()}km/h",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Text(
                                    "Humidity",
                                    style: TextStyle(color: Colors.white60),
                                  ),
                                  Text(
                                    "${api.datam!.current.avghumidity.toInt()}%",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 100),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Today",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            "View Full Report",
                            style: TextStyle(color: Colors.blue),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        height: 150,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount:
                              api.datam!.forecast.forecastday[0].hour.length,
                          itemBuilder: (context, index) {
                            return SizedBox(
                              child: Column(
                                children: [
                                  Image.network(
                                    "http:${api.datam!.forecast.forecastday[0].hour[index].condition.icon}",
                                    fit: BoxFit.fill,
                                  ),
                                  SizedBox(height: 5),

                                  0 < index && 12 > index
                                      ? Text(
                                          "${(index).toDouble().toStringAsFixed(2)} AM",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        )
                                      : index == 0
                                      ? Text(
                                          "${(12).toDouble().toStringAsFixed(2)} AM",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        )
                                      : index == 11
                                      ? Text(
                                          "${(12).toDouble().toStringAsFixed(2)} PM",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        )
                                      : Text(
                                          "${(index % 12).toDouble().toStringAsFixed(2)} PM",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                          ),
                                        ),
                                  SizedBox(height: 10),
                                  Text(
                                    "${api.datam!.forecast.forecastday[0].hour[index].tempC.toInt()}°",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
          }
        },
      ),
    );
  }
}
