import 'package:flutter/material.dart';
import '../services/ble_service.dart';

class DeviceProvider extends ChangeNotifier {
  final BleService _bleService = BleService();
  bool isConnected = false;
  double batteryLevel = 0.0;
  String deviceId = '';

  Future<void> connectDevice() async {
    try {
      await _bleService.scanAndConnect();
      isConnected = true;
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }

  void disconnect() {
    isConnected = false;
    notifyListeners();
  }
}

