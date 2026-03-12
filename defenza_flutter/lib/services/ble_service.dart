import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import '../core/constants.dart';

class BleService {
  FlutterBluePlus flutterBlue = FlutterBluePlus.instance;
  BluetoothDevice? connectedDevice;
  BluetoothCharacteristic? emergencyCharacteristic;

  Future<void> scanAndConnect() async {
    // Start scan
    flutterBlue.startScan(timeout: const Duration(seconds: 4));

    // Stop scanning after duration passed
    await Future.delayed(const Duration(seconds: 4));
    flutterBlue.stopScan();

    // Connect to first DEFENZA device
    var subscription = flutterBlue.scanResults.listen((results) {
      for (ScanResult r in results) {
        if (r.device.name == 'DEFENZA' || r.device.name?.startsWith('ESP32') == true) {
          connectToDevice(r.device);
          break;
        }
      }
    });
  }

  Future<void> connectToDevice(BluetoothDevice device) async {
    await device.connect();
    connectedDevice = device;
    
    List<BluetoothService> services = await device.discoverServices();
    for (BluetoothService service in services) {
      if (service.uuid.toString() == DefenzaConstants.bleServiceUuid) {
        for (BluetoothCharacteristic characteristic in service.characteristics) {
          if (characteristic.uuid.toString() == DefenzaConstants.emergencyCharUuid) {
            emergencyCharacteristic = characteristic;
            await characteristic.setNotifyValue(true);
            characteristic.lastValueStream.listen((value) {
              if (value.isNotEmpty && value[0] == 1) {
                // Emergency trigger from wristband
                // Notify provider
              }
            });
          }
        }
      }
    }
  }
}

