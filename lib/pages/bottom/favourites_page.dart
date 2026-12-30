import 'package:material_ui/material_ui.dart';

class FavouritesPage extends StatelessWidget {
  const FavouritesPage({super.key});

  static const _favourites = [
    (
      'Nagarkot Short escape',
      'Nrs 2000 / person',
      'assets/images/nagarkot.jpg',
    ),
    ('Lakeside Boat Ride', 'Nrs 500 / person', 'assets/images/boat.jpg'),
    ('Cozy Cafes & Date spots', 'Nrs 500 / person', 'assets/images/cafe.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (name, price, image) in _favourites)
            Card(
              child: ListTile(
                leading: Image.asset(
                  image,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_outlined),
                ),
                title: Text(name),
                subtitle: Text(price),
                trailing: const Icon(Icons.favorite, color: Colors.red),
              ),
            ),
        ],
      ),
    );
  }
}
