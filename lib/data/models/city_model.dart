class CityModel {
  final int placeId;
  final String licence;
  final String osmType;
  final int osmId;
  final String lat;
  final String lon;
  final String classCity;
  final String type;
  final int placeRank;
  final double importance;
  final String addressType;
  final String name;
  final String displayName;

  CityModel({
    required this.placeId,
    required this.licence,
    required this.osmType,
    required this.osmId,
    required this.lat,
    required this.lon,
    required this.classCity,
    required this.type,
    required this.placeRank,
    required this.importance,
    required this.addressType,
    required this.name,
    required this.displayName,
  });

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      placeId: json['place_id'],
      licence: json['licence'],
      osmType: json['osm_type'],
      osmId: json['osm_id'],
      lat: json['lat'],
      lon: json['lon'],
      classCity: json['class'],
      type: json['type'],
      placeRank: json['place_rank'],
      importance: json['importance'],
      addressType: json['addresstype'],
      name: json['name'],
      displayName: json['display_name'],
    );
  }
}
