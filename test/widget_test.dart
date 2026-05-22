import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:real_time_location_tracker/data/datasources/location_local_data_source.dart';
import 'package:real_time_location_tracker/domain/usecases/get_location_updates_usecase.dart';
import 'package:real_time_location_tracker/presentation/controllers/map_notifier.dart';
import 'package:real_time_location_tracker/presentation/pages/map_page.dart';

void main() {
  testWidgets('Map screen structure injection verification test', (WidgetTester tester) async {

    final dataSource = LocationLocalDataSource();
    final useCase = GetLocationUpdatesUseCase(dataSource);
    final mapNotifier = MapNotifier(useCase);

    await tester.pumpWidget(MaterialApp(
      home: MapPage(notifier: mapNotifier),
    ));

    // Verify if our Real-Time AppBar title accurately renders on initialization
    expect(find.text('Real-Time Location Tracker'), findsOneWidget);
  });
}