import 'dart:math';
import 'package:dio/dio.dart';
import 'package:mechie_bro/features/mechanics/data/models/mechanic_model.dart';
import 'package:mechie_bro/core/network/api_client.dart';

abstract class MechanicRemoteDataSource {
  Future<List<MechanicModel>> getNearestMechanics(double lat, double lng);
}

class MechanicRemoteDataSourceImpl implements MechanicRemoteDataSource {
  final Dio dio;

  MechanicRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<MechanicModel>> getNearestMechanics(double lat, double lng) async {
    // START MOCK IMPLEMENTATION
    // Simulating API latency
    await Future.delayed(const Duration(seconds: 1));

    // Generate random nearby coordinates for demo purposes relative to user location
    // Or just return static data as per request MVP
    
    // We will ignore the actual API call for now since we don't have a real backend
    // try {
    //   final response = await dio.get('/nearest', queryParameters: {'lat': lat, 'lng': lng});
    //   return (response.data as List).map((e) => MechanicModel.fromJson(e)).toList();
    // } catch (e) {
      // Fallback to Mock Data
      return _getMockMechanics(lat, lng);
    // }
    // END MOCK IMPLEMENTATION
  }

  List<MechanicModel> _getMockMechanics(double userLat, double userLng) {
    // Pseudo-random offset generation to simulate mechanics around the user
    // In a real app, this would come from the server calculation
    
    // Random generator
    final random = Random();
    
    return [
      MechanicModel(
        name: "Shoaib Mechanic",
        phone: "9999999992", 
        lat: userLat + 0.005, // Slight offset
        lng: userLng + 0.005,
        distanceKm: 0.8,
        area: "Noida Sector 18",
      ),
      MechanicModel(
        name: "Rahul Bike Point",
        phone: "9876543210",
        lat: userLat - 0.003,
        lng: userLng + 0.002,
        distanceKm: 1.2,
        area: "Sector 62",
      ),
      MechanicModel(
        name: "Express Fix",
        phone: "8888888888",
        lat: userLat + 0.001, 
        lng: userLng - 0.004,
        distanceKm: 2.5,
        area: "Indirapuram",
      ),
    ];
  }
}
