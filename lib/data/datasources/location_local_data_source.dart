import 'dart:async';
import 'package:geolocator/geolocator.dart';
import '../../domain/entities/location_entity.dart';

class LocationLocalDataSource {
  Stream<LocationEntity> getLocationStream(Duration interval) async* {
    // Check system GPS activation service
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) throw Exception('The device doesnt even have location services!');

    // Request app runtime permission
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location infrastructure hardware permissions dynamic block runtime error!');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location configurations parameter completely permanently blocked.');
    }

    Position initialPos = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
    yield LocationEntity(latitude: initialPos.latitude, longitude: initialPos.longitude);

    // Dynamic continuous looping stream sequence for every 10-second tick intervals
    yield* Stream.periodic(interval).asyncMap((_) async {
      Position pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      return LocationEntity(latitude: pos.latitude, longitude: pos.longitude);
    });
  }
}