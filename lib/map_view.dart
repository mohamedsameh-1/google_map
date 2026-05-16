import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:map_test/location_service.dart';
import 'package:provider/provider.dart';

class GoogleMapView extends StatelessWidget {
  const GoogleMapView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<LocationService>(
        builder: (context, value, child) {
          if (value.currentPosition == null) {
            return Center(child: CircularProgressIndicator());
          }
          return GoogleMap(
            // myLocationEnabled: true,
            initialCameraPosition: CameraPosition(
              target: LatLng(
                value.currentPosition!.latitude,
                value.currentPosition!.longitude,
              ),
              zoom: 14.5,
            ),
            onMapCreated: (controller) {
              value.mapController.complete(controller);
              value.addCurrentMarker();
              // value.polyLine();
            },
            onTap: value.newMarker,
            markers: value.markers,
            // polylines: value.polylines,
          );
        },
      ),
    );
  }
}
