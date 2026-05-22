import 'package:flutter/material.dart';
import 'data/datasources/location_local_data_source.dart';
import 'domain/usecases/get_location_updates_usecase.dart';
import 'presentation/controllers/map_notifier.dart';
import 'presentation/pages/map_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Sequential Clean Architecture Dependency Inject graph integration connection
  final dataSource = LocationLocalDataSource();
  final useCase = GetLocationUpdatesUseCase(dataSource);
  final mapNotifier = MapNotifier(useCase);

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Real-Time Location Tracker',
    home: MapPage(notifier: mapNotifier),
  ));
}