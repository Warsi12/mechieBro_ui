import 'package:equatable/equatable.dart';

class Mechanic extends Equatable {
  final String name;
  final String phone;
  final double lat;
  final double lng;
  final double distanceKm;
  final String area;

  const Mechanic({
    required this.name,
    required this.phone,
    required this.lat,
    required this.lng,
    required this.distanceKm,
    required this.area,
  });

  @override
  List<Object?> get props => [name, phone, lat, lng, distanceKm, area];
}
