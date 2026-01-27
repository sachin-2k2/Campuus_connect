// // import 'dart:async';
// // import 'package:campusconnect/student/register.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_map/flutter_map.dart';
// // import 'package:latlong2/latlong.dart';

// // class Track_Bus extends StatefulWidget {
// //   final int bid;
// //   const Track_Bus({super.key, required this.bid});

// //   @override
// //   State<Track_Bus> createState() => _Track_BusState();
// // }

// // class _Track_BusState extends State<Track_Bus> {
// //   LatLng? busLocation;
// //   final MapController mapController = MapController();
// //   Timer? timer;
// //   bool isLoading = true;
// //   String? errorMessage;

// //   @override
// //   void initState() {
// //     super.initState();

// //     // Fetch initial location
// //     trackBusLocation();

// //     // Refresh bus location every 5 seconds
// //     timer = Timer.periodic(const Duration(seconds: 5), (_) {
// //       trackBusLocation();
// //     });
// //   }

// //   @override
// //   void dispose() {
// //     // Cancel the timer when the widget is removed
// //     timer?.cancel();
// //     super.dispose();
// //   }

// //   Future<void> trackBusLocation() async {
// //     try {
// //       final response = await dio.get('$baseurl/locations/${widget.bid}');
// //       print(response.data);

// //       if (!mounted) return; // Stop if widget is disposed

// //       if (response.statusCode == 200) {
// //         final data = response.data;
// //         LatLng? newLocation;

// //         if (data is List && data.isNotEmpty) {
// //           final locationData = data[0];
// //           newLocation = LatLng(
// //             double.parse(locationData['latitude'].toString()),
// //             double.parse(locationData['longitude'].toString()),
// //           );
// //         } else if (data is Map) {
// //           newLocation = LatLng(
// //             double.parse(data['latitude'].toString()),
// //             double.parse(data['longitude'].toString()),
// //           );
// //         } else {
// //           setState(() {
// //             errorMessage = 'Invalid response format';
// //             isLoading = false;
// //           });
// //           return;
// //         }

// //         // Update state safely
// //         setState(() {
// //           busLocation = newLocation;
// //           isLoading = false;
// //           errorMessage = null;
// //         });

// //         // Move the map safely after build
// //         WidgetsBinding.instance.addPostFrameCallback((_) {
// //           if (mounted && newLocation != null) {
// //             mapController.move(newLocation, 15.0);
// //           }
// //         });
// //       } else {
// //         setState(() {
// //           errorMessage = 'Failed to load bus location: ${response.statusCode}';
// //           isLoading = false;
// //         });
// //       }
// //     } catch (e) {
// //       print('Error fetching bus location: $e');
// //       if (!mounted) return;
// //       setState(() {
// //         errorMessage = 'Error connecting to server: $e';
// //         isLoading = false;
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Track Bus'),
// //         backgroundColor: Colors.blue,
// //       ),
// //       body: _buildBody(),
// //     );
// //   }

// //   Widget _buildBody() {
// //     if (isLoading) {
// //       return const Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             CircularProgressIndicator(),
// //             SizedBox(height: 20),
// //             Text('Loading bus location...'),
// //           ],
// //         ),
// //       );
// //     }

// //     if (errorMessage != null) {
// //       return Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             const Icon(Icons.error, color: Colors.red, size: 50),
// //             const SizedBox(height: 20),
// //             Text(
// //               errorMessage!,
// //               style: const TextStyle(color: Colors.red),
// //               textAlign: TextAlign.center,
// //             ),
// //             const SizedBox(height: 20),
// //             ElevatedButton(
// //               onPressed: trackBusLocation,
// //               child: const Text('Retry'),
// //             ),
// //           ],
// //         ),
// //       );
// //     }

// //     if (busLocation == null) {
// //       return const Center(child: Text('No bus location available'));
// //     }

// //     return FlutterMap(
// //       mapController: mapController,
// //       options: MapOptions(
// //         initialCenter: busLocation!,
// //         initialZoom: 15.0,
// //         interactionOptions: const InteractionOptions(
// //           flags: InteractiveFlag.all,
// //         ),
// //         onMapReady: () {
// //           print('Map is ready');
// //         },
// //       ),
// //       children: [
// //         TileLayer(
// //           urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
// //           userAgentPackageName: 'com.example.campusconnect',
// //         ),
// //         MarkerLayer(
// //           markers: [
// //             Marker(
// //               point: busLocation!,
// //               width: 50,
// //               height: 50,
// //               child: const Icon(
// //                 Icons.directions_bus,
// //                 color: Colors.red,
// //                 size: 40,
// //               ),
// //             ),
// //           ],
// //         ),
// //         RichAttributionWidget(
// //           attributions: [
// //             TextSourceAttribution(
// //               'OpenStreetMap contributors',
// //               onTap: () => print('OpenStreetMap attribution tapped'),
// //             ),
// //           ],
// //         ),
// //       ],
// //     );
// //   }
// // }
// import 'dart:async';
// import 'package:campusconnect/student/register.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';

// class Track_Bus extends StatefulWidget {
//   final int bid;
//   const Track_Bus({super.key, required this.bid});

//   @override
//   State<Track_Bus> createState() => _Track_BusState();
// }

// class _Track_BusState extends State<Track_Bus> {
//   LatLng? busLocation;

//   // 🎓 FIXED COLLEGE DESTINATION
//   final LatLng collegeLocation = LatLng(
//     11.225785, // 🔴 CHANGE: College Latitude
//     76.911613, // 🔴 CHANGE: College Longitude
//   );

//   final MapController mapController = MapController();
//   Timer? timer;

//   bool isLoading = true;
//   String? errorMessage;

//   List<LatLng> routePoints = [];

//   @override
//   void initState() {
//     super.initState();
//     trackBusLocation();

//     timer = Timer.periodic(const Duration(seconds: 5), (_) {
//       trackBusLocation();
//     });
//   }

//   @override
//   void dispose() {
//     timer?.cancel();
//     super.dispose();
//   }

//   // ================= BUS LOCATION =================
//   Future<void> trackBusLocation() async {
//     try {
//       final response = await dio.get('$baseurl/locations/${widget.bid}');
//       if (!mounted) return;

//       if (response.statusCode == 200) {
//         final data = response.data;
//         LatLng? newLocation;

//         if (data is List && data.isNotEmpty) {
//           final d = data[0];
//           newLocation = LatLng(
//             double.parse(d['latitude'].toString()),
//             double.parse(d['longitude'].toString()),
//           );
//         } else if (data is Map) {
//           newLocation = LatLng(
//             double.parse(data['latitude'].toString()),
//             double.parse(data['longitude'].toString()),
//           );
//         }

//         if (newLocation == null) {
//           setState(() {
//             errorMessage = 'Invalid bus location data';
//             isLoading = false;
//           });
//           return;
//         }

//         setState(() {
//           busLocation = newLocation;
//           isLoading = false;
//           errorMessage = null;
//         });

//         // Move camera to bus
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           if (mounted) {
//             mapController.move(newLocation!, 15);
//           }
//         });

//         // 🔥 ALWAYS ROUTE TO COLLEGE
//         fetchRoute(newLocation!, collegeLocation);
//       }
//     } catch (e) {
//       if (!mounted) return;
//       setState(() {
//         errorMessage = 'Server error: $e';
//         isLoading = false;
//       });
//     }
//   }

//   // ================= ROUTE (OSRM) =================
//   Future<void> fetchRoute(LatLng start, LatLng end) async {
//     final url =
//         "https://router.project-osrm.org/route/v1/driving/"
//         "${start.longitude},${start.latitude};"
//         "${end.longitude},${end.latitude}"
//         "?overview=full&geometries=geojson";

//     debugPrint(url);

//     try {
//       final response = await dio.get(url);

//       if (response.statusCode == 200) {
//         final coords =
//             response.data['routes'][0]['geometry']['coordinates'];

//         setState(() {
//           routePoints = coords
//               .map<LatLng>((c) => LatLng(c[1], c[0]))
//               .toList();
//         });
//       }
//     } catch (e) {
//       debugPrint('Route error: $e');
//     }
//   }

//   // ================= UI =================
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Bus → College'),
//         backgroundColor: Colors.blue,
//       ),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     if (isLoading) {
//       return const Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             CircularProgressIndicator(),
//             SizedBox(height: 16),
//             Text('Tracking bus...')
//           ],
//         ),
//       );
//     }

//     if (errorMessage != null) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.error, size: 50, color: Colors.red),
//             const SizedBox(height: 16),
//             Text(errorMessage!, textAlign: TextAlign.center),
//             const SizedBox(height: 16),
//             ElevatedButton(
//               onPressed: trackBusLocation,
//               child: const Text('Retry'),
//             )
//           ],
//         ),
//       );
//     }

//     return FlutterMap(
//       mapController: mapController,
//       options: MapOptions(
//         initialCenter: busLocation!,
//         initialZoom: 15,
//         interactionOptions:
//             const InteractionOptions(flags: InteractiveFlag.all),
//       ),
//       children: [
//         TileLayer(
//           urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
//           userAgentPackageName: 'com.example.campusconnect',
//         ),

//         // ROUTE LINE
//         PolylineLayer(
//           polylines: [
//             if (routePoints.isNotEmpty)
//               Polyline(
//                 points: routePoints,
//                 strokeWidth: 4,
//               ),
//           ],
//         ),

//         // MARKERS
//         MarkerLayer(
//           markers: [
//             // BUS
//             Marker(
//               point: busLocation!,
//               width: 50,
//               height: 50,
//               child: const Icon(
//                 Icons.directions_bus,
//                 size: 40,
//                 color: Colors.red,
//               ),
//             ),

//             // COLLEGE
//             Marker(
//               point: collegeLocation,
//               width: 50,
//               height: 50,
//               child: const Icon(
//                 Icons.school,
//                 size: 40,
//                 color: Colors.blue,
//               ),
//             ),
//           ],
//         ),

//         RichAttributionWidget(
//           attributions: [
//             TextSourceAttribution(
//               'OpenStreetMap contributors',
//               onTap: () {},
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

import 'dart:async';
import 'package:campusconnect/student/register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:dio/dio.dart';

class Track_Bus extends StatefulWidget {
  final int bid;
  const Track_Bus({super.key, required this.bid});

  @override
  State<Track_Bus> createState() => _Track_BusState();
}

class _Track_BusState extends State<Track_Bus> {
  final MapController mapController = MapController();
  Timer? timer;

  LatLng? busLocation;
  LatLng? userLocation;
  List<LatLng> routePoints = [];

  bool isLoading = true;
  String? errorMessage;

  /// 🔒 FIXED COLLEGE LOCATION
  final LatLng collegeLocation = const LatLng(
    11.2588, // change if needed
    75.7804,
  );

  @override
  void initState() {
    super.initState();
    getUserLocation();
    trackBusLocation();

    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      trackBusLocation();
      getUserLocation();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // ---------------- USER LOCATION ----------------
  Future<void> getUserLocation() async {
    Location location = Location();

    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
    }

    if (permissionGranted != PermissionStatus.granted) return;

    final loc = await location.getLocation();

    if (!mounted) return;
    setState(() {
      userLocation = LatLng(loc.latitude!, loc.longitude!);
    });
  }

  // ---------------- BUS LOCATION ----------------
  Future<void> trackBusLocation() async {
    try {
      final response = await dio.get('$baseurl/locations/${widget.bid}');

      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = response.data;

        LatLng? newLocation;
        if (data is List && data.isNotEmpty) {
          final d = data[0];
          newLocation = LatLng(
            double.parse(d['latitude'].toString()),
            double.parse(d['longitude'].toString()),
          );
        } else if (data is Map) {
          newLocation = LatLng(
            double.parse(data['latitude'].toString()),
            double.parse(data['longitude'].toString()),
          );
        }

        if (newLocation == null) return;

        if (!mounted) return;
        setState(() {
          busLocation = newLocation;
          isLoading = false;
          errorMessage = null;
        });

        fetchRoute(newLocation, collegeLocation);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            mapController.move(newLocation!, 15);
          }
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  // ---------------- ROUTE (OSRM) ----------------
  Future<void> fetchRoute(LatLng start, LatLng end) async {
    final url =
        'https://router.project-osrm.org/route/v1/driving/'
        '${start.longitude},${start.latitude};'
        '${end.longitude},${end.latitude}'
        '?overview=full&geometries=geojson';

    try {
      final res = await Dio().get(url);
      final coordinates =
          res.data['routes'][0]['geometry']['coordinates'];

      if (!mounted) return;
      setState(() {
        routePoints =
            coordinates.map<LatLng>((c) => LatLng(c[1], c[0])).toList();
      });
    } catch (_) {
      // ignore route errors
    }
  }

  // ---------------- BUTTON ACTION ----------------
  void goToUserLocation() {
    if (userLocation == null) return;
    mapController.move(userLocation!, 16);
  }

  // ---------------- UI ----------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Track Bus'),
        backgroundColor: Colors.blue,
      ),
      body: _buildBody(),

      floatingActionButton: FloatingActionButton(
        onPressed: userLocation == null ? null : goToUserLocation,
        child: const Icon(Icons.my_location),
      ),
    );
  }

  Widget _buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return Center(child: Text(errorMessage!));
    }

    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: busLocation!,
        initialZoom: 15,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.campusconnect',
        ),

        // 🛣️ ROUTE
        if (routePoints.isNotEmpty)
          PolylineLayer(
            polylines: [
              Polyline(
                points: routePoints,
                strokeWidth: 4,
                color: Colors.blue,
              ),
            ],
          ),

        // 📍 MARKERS
        MarkerLayer(
          markers: [
            // 🚌 BUS
            if (busLocation != null)
              Marker(
                point: busLocation!,
                width: 50,
                height: 50,
                child: const Icon(
                  Icons.directions_bus,
                  color: Colors.red,
                  size: 40,
                ),
              ),

            // 🎓 COLLEGE
            Marker(
              point: collegeLocation,
              width: 50,
              height: 50,
              child: const Icon(
                Icons.school,
                color: Colors.green,
                size: 40,
              ),
            ),

            // 👤 USER
            if (userLocation != null)
              Marker(
                point: userLocation!,
                width: 40,
                height: 40,
                child: const Icon(
                  Icons.person_pin_circle,
                  color: Colors.blue,
                  size: 40,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
