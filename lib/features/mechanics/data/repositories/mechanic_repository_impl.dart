import 'package:mechie_bro/features/mechanics/data/datasources/mechanic_remote_datasource.dart';
import 'package:mechie_bro/features/mechanics/domain/entities/mechanic.dart';
import 'package:mechie_bro/features/mechanics/domain/repositories/mechanic_repository.dart';

class MechanicRepositoryImpl implements MechanicRepository {
  final MechanicRemoteDataSource remoteDataSource;

  MechanicRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Mechanic>> getNearestMechanics(double lat, double lng) async {
    final mechanicModels = await remoteDataSource.getNearestMechanics(lat, lng);
    return mechanicModels;
  }
}
