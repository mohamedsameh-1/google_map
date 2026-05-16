import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationService extends ChangeNotifier {
  Position? currentPosition;
  final Completer<GoogleMapController> mapController =
      Completer<GoogleMapController>();
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};
  LatLng? latLng;

  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
        'Location permissions are permanently denied, we cannot request permissions.',
      );
    }
    currentPosition = await Geolocator.getCurrentPosition();
    // markers.add(
    //   Marker(
    //     markerId: const MarkerId('1'),

    //     position: LatLng(currentPosition!.latitude, currentPosition!.longitude),
    //   ),
    // );
    notifyListeners();
  }

  void addCurrentMarker() {
    markers.add(
      Marker(
        markerId: const MarkerId('1'),

        position: LatLng(currentPosition!.latitude, currentPosition!.longitude),
      ),
    );
    notifyListeners();
  }

  void newMarker(LatLng latLong) async {
    final controller = await mapController.future;
    controller.animateCamera(
      CameraUpdate.newCameraPosition(CameraPosition(target: latLong, zoom: 15)),
    );
    markers.add(Marker(markerId: MarkerId('1'), position: latLong));
    latLng = latLong;

    // polyLine();
    notifyListeners();
  }

  // void polyLine() {
  //   polylines.add(
  //     Polyline(
  //       polylineId: const PolylineId('route'),

  //       color: Colors.blue,
  //       width: 5,
  //       points: [
  //         LatLng(currentPosition!.latitude, currentPosition!.longitude),
  //         latLng!,
  //         // const LatLng(30.0444, 31.2357),
  //       ],
  //     ),
  //   );
  //   notifyListeners();
  // }

  // Future<void> getDirections({required LatLng destination}) async {
  //   PolylinePoints polylinePoints = PolylinePoints(
  //     // apiKey: ,
  //   );

  //   PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
  //     request: PolylineRequest(
  //       origin: PointLatLng(
  //         currentPosition!.latitude,
  //         currentPosition!.longitude,
  //       ),

  //       destination: PointLatLng(destination.latitude, destination.longitude),

  //       mode: TravelMode.driving,
  //     ),
  //   );

  //   List<LatLng> polylineCoordinates = [];

  //   if (result.points.isNotEmpty) {
  //     for (var point in result.points) {
  //       polylineCoordinates.add(LatLng(point.latitude, point.longitude));
  //     }
  //   }

  //   polylines.clear();

  //   polylines.add(
  //     Polyline(
  //       polylineId: const PolylineId('route'),

  //       points: polylineCoordinates,

  //       width: 5,

  //       color: Colors.blue,
  //     ),
  //   );

  //   notifyListeners();
  // }
}
