import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/location_service.dart';

class LocationProvider extends ChangeNotifier {
  Position? _currentLocation;
  bool _isTracking = false;

  Position? get currentLocation => _currentLocation;
  bool get isTracking => _isTracking;

  void startTracking() {
    _isTracking = true;
    LocationService.getPositionStream().listen((position) {
      _currentLocation = position;
      notifyListeners();
    });
    notifyListeners();
  }

  void stopTracking() {
    _isTracking = false;
    notifyListeners();
  }
}

