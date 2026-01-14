import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mechie_bro/core/network/api_client.dart';
import 'package:mechie_bro/features/mechanics/data/datasources/mechanic_remote_datasource.dart';
import 'package:mechie_bro/features/mechanics/data/repositories/mechanic_repository_impl.dart';
import 'package:mechie_bro/features/mechanics/domain/entities/mechanic.dart';
import 'package:mechie_bro/features/mechanics/domain/repositories/mechanic_repository.dart';
import 'package:mechie_bro/features/mechanics/domain/usecases/get_nearby_mechanics.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mechie_bro/core/utils/location_service.dart';

// Data Sources & Repositories
final mechanicRemoteDataSourceProvider = Provider<MechanicRemoteDataSource>((ref) {
  return MechanicRemoteDataSourceImpl(dio: ApiClient().dio);
});

final mechanicRepositoryProvider = Provider<MechanicRepository>((ref) {
  return MechanicRepositoryImpl(remoteDataSource: ref.read(mechanicRemoteDataSourceProvider));
});

// Use Cases
final getNearbyMechanicsProvider = Provider<GetNearbyMechanics>((ref) {
  return GetNearbyMechanics(ref.read(mechanicRepositoryProvider));
});

// State
final userLocationProvider = FutureProvider<Position>((ref) async {
  return await LocationService.determinePosition();
});

final nearbyMechanicsProvider = FutureProvider.family<List<Mechanic>, Position>((ref, position) async {
  final getNearbyMechanics = ref.read(getNearbyMechanicsProvider);
  return await getNearbyMechanics(position.latitude, position.longitude);
});
