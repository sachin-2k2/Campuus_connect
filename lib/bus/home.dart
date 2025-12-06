import 'dart:async';

import 'package:campusconnect/bus/viewbookings.dart';
import 'package:campusconnect/student/login.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Driver_home extends StatefulWidget {
  const Driver_home({super.key});

  @override
  State<Driver_home> createState() => _Driver_homeState();
}

class _Driver_homeState extends State<Driver_home> {
  bool _isTracking = false;
  Position? _currentPosition;
  StreamSubscription<Position>? _positionStreamSubscription;
  String _trackingButtonText = 'Update Trip Status';
  Color _trackingButtonColor = Colors.blue;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }

  @override
  void dispose() {
    _stopLocationTracking();
    super.dispose();
  }

  Future<void> _checkLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Location permission is required')),
        );
      }
    }
  }

  void _startLocationTracking() async {
    // Check location service
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please enable location services')),
      );
      return;
    }

    // Check permission
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Location permission denied')));
      return;
    }

    setState(() {
      _isTracking = true;
      _trackingButtonText = 'Stop Tracking';
      _trackingButtonColor = Colors.red;
    });

    // Start listening to location updates
    _positionStreamSubscription =
        Geolocator.getPositionStream(
          locationSettings: LocationSettings(
            accuracy: LocationAccuracy.best,
            distanceFilter: 10, // Update every 10 meters
            timeLimit: Duration(seconds: 5), // Update every 5 seconds
          ),
        ).listen(
          (Position position) {
            setState(() {
              _currentPosition = position;
            });

            // Here you can send the location to your backend
            _sendLocationToServer(position);
          },
          onError: (error) {
            print('Location tracking error: $error');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Location tracking error: $error')),
            );
          },
        );

    // Get initial position
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );
      setState(() {
        _currentPosition = position;
      });
      _sendLocationToServer(position);
    } catch (e) {
      print('Error getting initial position: $e');
    }
  }

  void _stopLocationTracking() {
    _positionStreamSubscription?.cancel();
    setState(() {
      _isTracking = false;
      _trackingButtonText = 'Update Trip Status';
      _trackingButtonColor = Colors.blue;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Location tracking stopped')));
  }

  void _sendLocationToServer(Position position) {
    // Implement your API call to send location to backend
    print('Sending location to server:');
    print('Latitude: ${position.latitude}');
    print('Longitude: ${position.longitude}');
    print('Accuracy: ${position.accuracy} meters');
    print('Speed: ${position.speed} m/s');
    print('Timestamp: ${position.timestamp}');

    // Example API call (replace with your actual endpoint):
    /*
    http.post(
      Uri.parse('your-backend-url/api/driver-location'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'latitude': position.latitude,
        'longitude': position.longitude,
        'accuracy': position.accuracy,
        'speed': position.speed,
        'timestamp': position.timestamp?.toIso8601String(),
      }),
    );
    */
  }

  void logout(context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text(
          'Are you sure want to Logout?',
          style: TextStyle(fontSize: 16),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color.fromARGB(255, 12, 12, 12)),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Student_login()),
              );
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _toggleLocationTracking() {
    if (_isTracking) {
      _stopLocationTracking();
    } else {
      _startLocationTracking();
    }
  }

  void _showLocationDetails() {
    if (_currentPosition == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('No location data available')));
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Current Location'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Latitude: ${_currentPosition!.latitude.toStringAsFixed(6)}',
              ),
              Text(
                'Longitude: ${_currentPosition!.longitude.toStringAsFixed(6)}',
              ),
              Text(
                'Accuracy: ${_currentPosition!.accuracy?.toStringAsFixed(2) ?? 'N/A'} meters',
              ),
              Text(
                'Speed: ${_currentPosition!.speed?.toStringAsFixed(2) ?? 'N/A'} m/s',
              ),
              if (_currentPosition!.timestamp != null)
                Text('Time: ${_currentPosition!.timestamp!.toLocal()}'),
              SizedBox(height: 10),
              Text(
                _isTracking ? '📍 Live Tracking Active' : '📍 Tracking Stopped',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: _isTracking ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 218, 243, 236),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Image.asset(
                    'assets/images/logo1.png',
                    width: 100,
                    height: 100,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Campus Connect',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                ),

                // Location Status Indicator
                if (_currentPosition != null)
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(vertical: 10),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _isTracking ? Icons.location_on : Icons.location_off,
                          color: _isTracking ? Colors.green : Colors.grey,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isTracking
                                    ? 'Live Location Active'
                                    : 'Location Tracking Stopped',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: _isTracking
                                      ? Colors.green
                                      : Colors.grey,
                                ),
                              ),
                              Text(
                                'Lat: ${_currentPosition!.latitude.toStringAsFixed(4)}',
                                style: TextStyle(fontSize: 12),
                              ),
                              Text(
                                'Lng: ${_currentPosition!.longitude.toStringAsFixed(4)}',
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: _showLocationDetails,
                          icon: Icon(Icons.info_outline),
                          tooltip: 'View Location Details',
                        ),
                      ],
                    ),
                  ),

                SizedBox(height: 30),
                Text(
                  'DRIVER HOME PAGE',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
                SizedBox(height: 30),

                // Update Trip Status Button
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GestureDetector(
                    onTap: _toggleLocationTracking,
                    child: Container(
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: [
                            _trackingButtonColor,
                            _trackingButtonColor,
                            _trackingButtonColor.withOpacity(0.8),
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isTracking ? Icons.stop : Icons.bus_alert,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(width: 8),
                          Text(
                            _trackingButtonText,
                            style: TextStyle(color: Colors.white, fontSize: 17),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // View Bookings Button
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => View_bookings(),
                        ),
                      );
                    },
                    child: Container(
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: [
                            Colors.blue,
                            Colors.blue,
                            const Color.fromARGB(255, 86, 164, 88),
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.pending_actions_rounded,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'View Bookings',
                            style: TextStyle(color: Colors.white, fontSize: 17),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Logout Button
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GestureDetector(
                    onTap: () {
                      logout(context);
                    },
                    child: Container(
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        gradient: LinearGradient(
                          colors: [
                            Colors.red,
                            Colors.red,
                            Colors.red.withOpacity(0.8),
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.logout_outlined,
                            color: Colors.white,
                            size: 30,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Logout',
                            style: TextStyle(color: Colors.white, fontSize: 17),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Tracking Status Info
                if (_isTracking)
                  Container(
                    margin: EdgeInsets.all(20),
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info, color: Colors.green),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Live location tracking is active. Location updates are being sent to the server.',
                            style: TextStyle(color: Colors.green.shade800),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
