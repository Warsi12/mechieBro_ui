import 'package:mechie_bro/features/mechanics/domain/entities/mechanic.dart';

abstract class MechanicRepository {
  Future<List<Mechanic>> getNearestMechanics(double lat, double lng);
}
