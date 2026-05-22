import 'dart:async';
import '../../data/datasources/location_local_data_source.dart';
import '../entities/location_entity.dart';

class GetLocationUpdatesUseCase {
  final LocationLocalDataSource _dataSource;

  GetLocationUpdatesUseCase(this._dataSource);

  Stream<LocationEntity> call() {
    return _dataSource.getLocationStream(const Duration(seconds: 10));
  }
}