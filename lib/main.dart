import 'package:flutter/material.dart';
import 'package:map_test/location_service.dart';
import 'package:map_test/map_view.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: ChangeNotifierProvider<LocationService>(
        create: (context) => LocationService()..getCurrentLocation(),
        child: GoogleMapView(),
      ),
    );
  }
}
