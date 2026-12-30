import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF05003A),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 48)),
            const SizedBox(height: 12),
            const Text(
              'User 1',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Text(
              'user@gmail.com',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 20),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Chip(label: Text('90 Reviews')),
                Chip(label: Text('15 Saved')),
                Chip(label: Text('5 Trips')),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'My Activity',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Card(
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.star_border),
                    title: Text('My Reviews'),
                  ),
                  ListTile(
                    leading: Icon(Icons.bookmark_border),
                    title: Text('Saved Places'),
                  ),
                  ListTile(
                    leading: Icon(Icons.more_horiz),
                    title: Text('Other Options'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {},
              child: const Text('Log Out'),
            ),
          ],
        ),
      ),
    );
  }
}
