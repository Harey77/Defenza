import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/device_provider.dart';
import '../core/theme.dart';

class DevicePairingScreen extends StatelessWidget {
  const DevicePairingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Device Pairing'),
        backgroundColor: DefenzaTheme.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Consumer<DeviceProvider>(
          builder: (context, deviceProvider, child) {
            return Column(
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(
                          Icons.bluetooth_searching,
                          size: 64,
                          color: DefenzaTheme.primaryColor,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          deviceProvider.isConnected ? 'Connected!' : 'Scan for Wristband',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton.icon(
                          onPressed: deviceProvider.isConnected ? null : deviceProvider.connectDevice,
                          icon: deviceProvider.isConnected 
                            ? const Icon(Icons.check_circle)
                            : const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              ),
                          label: Text(deviceProvider.isConnected ? 'Connected' : 'Pair DEFENZA Band'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Make sure Bluetooth is enabled\nand device is in pairing mode',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: DefenzaTheme.textSecondary),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

