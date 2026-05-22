import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/usecases/get_location_updates_usecase.dart';

class MapState {
  final Set<Marker> markers;
  final Set<Polyline> polylines;
  final LatLng? latestLocation;
  final String? errorMessage;

  MapState({required this.markers, required this.polylines, this.latestLocation, this.errorMessage});
}

class MapNotifier extends ChangeNotifier {
  final GetLocationUpdatesUseCase _getLocationUpdates;
  StreamSubscription<LocationEntity>? _subscription;

  final List<LatLng> _routePoints = [];
  MapState _state = MapState(markers: {}, polylines: {});
  MapState get state => _state;

  MapNotifier(this._getLocationUpdates);

  void startTracking() {
    _subscription?.cancel();
    _subscription = _getLocationUpdates().listen((locationEntity) {
      final currentLatLng = LatLng(locationEntity.latitude, locationEntity.longitude);
      _routePoints.add(currentLatLng);


      final updatedMarkers = {
        Marker(
          markerId: const MarkerId('assignment_live_marker'),
          position: currentLatLng,
          infoWindow: InfoWindow(
            title: 'Noman location',
            snippet: 'Lat: ${currentLatLng.latitude.toStringAsFixed(4)}, Lng: ${currentLatLng.longitude.toStringAsFixed(4)}',
          ),
        )
      };


      final updatedPolylines = {
        Polyline(
          polylineId: const PolylineId('assignment_polyline_route'),
          points: _routePoints,
          color: Colors.blue,
          width: 5,
        )
      };

      _state = MapState(markers: updatedMarkers, polylines: updatedPolylines, latestLocation: currentLatLng);
      notifyListeners();
    }, onError: (err) {
      _state = MapState(markers: {}, polylines: {}, errorMessage: err.toString());
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}