import 'package:mechie_bro/features/mechanics/domain/entities/mechanic.dart';

class MechanicModel extends Mechanic {
  const MechanicModel({
    required String name,
    required String phone,
    required double lat,
    required double lng,
    required double distanceKm,
    required String area,
  }) : super(
          name: name,
          phone: phone,
          lat: lat,
          lng: lng,
          distanceKm: distanceKm,
          area: area,
        );

  factory MechanicModel.fromJson(Map<String, dynamic> json) {
    return MechanicModel(
      name: json['name'] as String,
      phone: json['phone'] as String,
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
      distanceKm: (json['distance_km'] as num).toDouble(),
      area: json['area'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phone': phone,
      'lat': lat,
      'lng': lng,
      'distance_km': distanceKm,
      'area': area,
    };
  }
}
