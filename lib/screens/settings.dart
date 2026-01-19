import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView(
        children: [
          ListTile(title: const Text('Account')),
          ListTile(title: const Text('Privacy')),
          ListTile(title: const Text('Notifications')),
          ListTile(title: const Text('Help & Support')),
          ListTile(title: const Text('About')),
        ],
      ),
    );
  }
}
