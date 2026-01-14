import 'package:mechie_bro/features/mechanics/domain/entities/mechanic.dart';
import 'package:mechie_bro/features/mechanics/domain/repositories/mechanic_repository.dart';

class GetNearbyMechanics {
  final MechanicRepository repository;

  GetNearbyMechanics(this.repository);

  Future<List<Mechanic>> call(double lat, double lng) async {
    return await repository.getNearestMechanics(lat, lng);
  }
}
