class Wheather {
  final String cityName;
  final String temp;
  final String imageUrl;
  final String countryURL;
  final String condition;

  Wheather({
    required this.cityName,
    required this.temp,
    required this.imageUrl,
    required this.countryURL,
    required this.condition,
  });
}

class WheatherModel {
  List<Wheather> countries;
  WheatherModel({required this.countries});

  factory WheatherModel.fromJson(Map<String, dynamic> json) {
    List<Wheather> temp = json["country"].map<Wheather>((c) {
      return Wheather(
        cityName: c["name"],
        temp: c["tempreature"],
        imageUrl: c["weatherImageUrl"],
        countryURL: c["countryImageUrl"],
        condition: c["weatherCondition"],
      );
    }).toList();
    return WheatherModel(countries: temp);
  }
}
