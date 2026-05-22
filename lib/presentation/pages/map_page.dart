import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../controllers/map_notifier.dart';

class MapPage extends StatefulWidget {
  final MapNotifier notifier;
  const MapPage({super.key, required this.notifier});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    widget.notifier.addListener(_onStateChanged);
    widget.notifier.startTracking();
  }

  @override
  void dispose() {
    widget.notifier.removeListener(_onStateChanged);
    _mapController?.dispose();
    super.dispose();
  }

  void _onStateChanged() {
    final latestLocation = widget.notifier.state.latestLocation;

    if (latestLocation != null && _mapController != null) {
      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(CameraPosition(target: latestLocation, zoom: 16)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Real-Time Location Tracker'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListenableBuilder(
        listenable: widget.notifier,
        builder: (context, _) {
          return GoogleMap(
            initialCameraPosition: const CameraPosition(target: LatLng(0.0, 0.0), zoom: 2),
            markers: widget.notifier.state.markers,
            polylines: widget.notifier.state.polylines,
            onMapCreated: (controller) => _mapController = controller,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: true,
          );
        },
      ),
    );
  }
}