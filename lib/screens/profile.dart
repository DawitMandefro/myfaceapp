import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: ListView(
        children: [
          // Cover photo
          Container(
            height: 140,
            color: Colors.grey[300],
            child: const Center(child: Text('Cover Photo Placeholder')),
          ),
          // Avatar & name
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                CircleAvatar(
                    radius: 42,
                    backgroundImage:
                        AssetImage('assets/images/new_pages/photo1.jpg')),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Jane Doe',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 4),
                    Text('Software Engineer • Loves Flutter'),
                  ],
                )
              ],
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Posts',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                SizedBox(height: 10),
                // Simple mock posts
                Card(
                    child:
                        ListTile(title: Text('Hello world — my first post'))),
                Card(
                    child:
                        ListTile(title: Text('Loving Flutter — building UI'))),
              ],
            ),
          )
        ],
      ),
    );
  }
}
