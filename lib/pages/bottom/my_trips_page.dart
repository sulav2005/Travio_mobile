import 'package:material_ui/material_ui.dart';

class MyTripsPage extends StatelessWidget {
  const MyTripsPage({super.key});

  static const _trips = [
    ('Lakeside Boat Ride', 'Pokhara · 15 Jan 2027', 'Upcoming'),
    ('Nagarkot Short escape', 'Nagarkot · 6 Feb 2027', 'Upcoming'),
    ('After Dark', 'Pokhara · 12 Nov 2026', 'Completed'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Trips')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (name, details, status) in _trips)
            Card(
              child: ListTile(
                leading: const Icon(Icons.work_outline),
                title: Text(name),
                subtitle: Text(details),
                trailing: Text(status),
              ),
            ),
        ],
      ),
    );
  }
}
