import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mechie_bro/features/mechanics/domain/entities/mechanic.dart';

class MechanicMapView extends StatefulWidget {
  final List<Mechanic> mechanics;
  final double initialLat;
  final double initialLng;

  const MechanicMapView({
    super.key,
    required this.mechanics,
    required this.initialLat,
    required this.initialLng,
  });

  @override
  State<MechanicMapView> createState() => _MechanicMapViewState();
}

class _MechanicMapViewState extends State<MechanicMapView> {
  final Completer<GoogleMapController> _controller = Completer<GoogleMapController>();
  late Set<Marker> _markers;

  @override
  void initState() {
    super.initState();
    _markers = _createMarkers();
  }

  Set<Marker> _createMarkers() {
    final markers = <Marker>{};

    // User Location Marker
    markers.add(
      Marker(
        markerId: const MarkerId('user_location'),
        position: LatLng(widget.initialLat, widget.initialLng),
        infoWindow: const InfoWindow(title: 'You are here'),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
    );

    // Mechanic Markers
    for (var mechanic in widget.mechanics) {
      markers.add(
        Marker(
          markerId: MarkerId(mechanic.phone), // Assuming phone is unique for MVP
          position: LatLng(mechanic.lat, mechanic.lng),
          infoWindow: InfoWindow(
            title: mechanic.name,
            snippet: '${mechanic.distanceKm} km away',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        ),
      );
    }

    return markers;
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      mapType: MapType.normal,
      initialCameraPosition: CameraPosition(
        target: LatLng(widget.initialLat, widget.initialLng),
        zoom: 14,
      ),
      markers: _markers,
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      onMapCreated: (GoogleMapController controller) {
        _controller.complete(controller);
      },
    );
  }
}
