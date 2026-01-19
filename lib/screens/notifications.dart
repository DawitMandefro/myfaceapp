import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  final List<Map<String, String>> mockNotifications = const [
    {'title': 'Alice liked your post', 'time': '2m'},
    {'title': 'Bob commented: Nice!', 'time': '10m'},
    {'title': 'Cleo started following you', 'time': '1h'},
    {'title': 'Dan mentioned you in a post', 'time': '3h'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(8),
        itemCount: mockNotifications.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = mockNotifications[index];
          return ListTile(
            title: Text(item['title']!),
            subtitle: Text(item['time']!),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Open notification')),
            ),
          );
        },
      ),
    );
  }
}
