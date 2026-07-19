import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// =========================================================
// CATATAN PENTING:
// Sebelum menjalankan, tambahkan API Key Google Maps Anda:
//   - Android: android/app/src/main/AndroidManifest.xml
//     <meta-data android:name="com.google.android.geo.API_KEY"
//                android:value="YOUR_API_KEY_HERE"/>
//   - Web   : web/index.html di dalam tag <head>
//     <script src="https://maps.googleapis.com/maps/api/js?key=YOUR_API_KEY"></script>
// =========================================================

void main() {
  runApp(MapsApp());
}

class MapsApp extends StatefulWidget {
  @override
  State<MapsApp> createState() => _MapsAppState();
}

class _MapsAppState extends State<MapsApp> {
  final Set<Marker> _markers = {};

  // Koordinat awal: Kampus UMA Medan (Task E.2)
  final LatLng _initialPosition = LatLng(3.590295, 98.6786);
  List<Location> _locations = [];

  @override
  void initState() {
    super.initState();
    _fetchLocations();
  }

  Future<void> _fetchLocations() async {
    try {
      // Gunakan http://10.0.2.2/api_modul9/ untuk Emulator Android
      final response = await http
          .get(Uri.parse('http://127.0.0.1/api_modul9/get_locations.php'));

      if (response.statusCode == 200) {
        final List<dynamic> locationJson = json.decode(response.body);
        setState(() {
          _locations =
              locationJson.map((json) => Location.fromJson(json)).toList();
          _addMarkers();
        });
      } else {
        throw Exception('Failed to load locations');
      }
    } catch (e) {
      print('Error fetching locations: $e');
    }
  }

  void _addMarkers() {
    _markers.clear();
    _locations.forEach((location) {
      _markers.add(
        Marker(
          markerId: MarkerId(location.id),
          position: LatLng(double.parse(location.latitude),
              double.parse(location.longitude)),
          infoWindow: InfoWindow(
            title: location.name,
            snippet: 'Lat: ${location.latitude}, Lon: ${location.longitude}',
          ),
        ),
      );
    });
    setState(() {});
  }



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[700],
          foregroundColor: Colors.white,
          title: const Text('Google Maps - UMA'),
        ),
        body: GoogleMap(
          onMapCreated: (controller) {},
          initialCameraPosition: CameraPosition(
            target: _initialPosition,
            zoom: 16.0,
          ),
          markers: _markers,
        ),
      ),
    );
  }
}

// Model class untuk data Lokasi dari API
class Location {
  final String id;
  final String name;
  final String latitude;
  final String longitude;

  Location(
      {required this.id,
      required this.name,
      required this.latitude,
      required this.longitude});

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'].toString(),
      name: json['name'],
      latitude: json['latitude'].toString(),
      longitude: json['longitude'].toString(),
    );
  }
}
