import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../providers/device_provider.dart';
import '../providers/location_provider.dart';
import '../widgets/sos_button.dart';
import 'emergency_contacts_screen.dart';
import 'device_pairing_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DEFENZA Dashboard'),
        backgroundColor: DefenzaTheme.primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Device Status Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Consumer<DeviceProvider>(
                  builder: (context, deviceProvider, child) {
                    return Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              deviceProvider.isConnected ? Icons.bluetooth_connected : Icons.bluetooth_disabled,
                              color: deviceProvider.isConnected ? Colors.green : Colors.red,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              deviceProvider.isConnected ? 'Connected' : 'Disconnected',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        LinearProgressIndicator(
                          value: deviceProvider.batteryLevel / 100,
                          backgroundColor: Colors.grey[300],
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                        ),
                        Text('${(deviceProvider.batteryLevel).toStringAsFixed(0)}% Battery'),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 32),
            // BIG SOS Button
            SOSButton(onPressed: () {
              // Trigger emergency
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Emergency triggered!'), backgroundColor: DefenzaTheme.sosColor),
              );
            }),
            const SizedBox(height: 24),
            // Quick Actions
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DevicePairingScreen())),
                    icon: const Icon(Icons.bluetooth_searching),
                    label: const Text('Pair Device'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EmergencyContactsScreen())),
                    icon: const Icon(Icons.contacts),
                    label: const Text('Contacts'),
                  ),
                ),
              ],
            ),
            // Current Location Preview
            const SizedBox(height: 24),
            Consumer<LocationProvider>(
              builder: (context, locationProvider, child) {
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const Text('Current Location'),
                        Text(locationProvider.currentLocation?.latitude.toString() ?? 'Getting location...'),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}

