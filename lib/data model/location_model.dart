class LocationModel {
  final String name;
  final String country;
  final String localtime;
  LocationModel({
    required this.name,
    required this.country,
    required this.localtime,
  });

  factory LocationModel.fromjson(Map<String, dynamic> json) {
    return LocationModel(
      name: json["name"],
      country: json["country"],
      localtime: json["localtime"],
    );
  }
}
