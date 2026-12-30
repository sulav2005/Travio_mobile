// Dummy Data
import 'package:material_ui/material_ui.dart';

const _navy = Color(0xFF0B0B3B);

class Place {
  final String name, location, image;
  final int price;
  final double rating;

  const Place(this.name, this.location, this.price, this.rating, this.image);
}

// Dummy data
const _places = [
  Place(
    'Nagarkot Short escape',
    'Nagarkot, Kathmandu Valley',
    2000,
    4.5,
    'assets/images/nagarkot.jpg',
  ),
  Place('Lakeside Boat Ride', 'Pokhara', 500, 4.6, 'assets/images/boat.jpg'),
  Place('After Dark', 'Pokhara', 12000, 4.7, 'assets/images/nightlife.jpg'),
  Place(
    'Cozy Cafes & Date spots',
    'Pokhara',
    500,
    4.6,
    'assets/images/cafe.jpg',
  ),
];

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFBF7),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'YOUR NEXT CHAPTER',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            const Text(
              'Somewhere new.',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: _navy,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Where do you want to go?',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final label in ['All tours', 'Nature', 'Culture', 'Food'])
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: _navy,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      label,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Go somewhere new,',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: _navy,
              ),
            ),
            const Text('Handpicked experiences, without the hassle.'),
            const SizedBox(height: 12),
            for (final place in _places) _PlaceCard(place: place),
            const Text('Local guides. Genuine connections.'),
          ],
        ),
      ),
    );
  }
}

class _PlaceCard extends StatelessWidget {
  final Place place;

  const _PlaceCard({required this.place});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            place.image,
            height: 170,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 170,
              color: const Color(0xFFE8E6F5),
              child: const Center(child: Icon(Icons.image_outlined, size: 40)),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  place.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: _navy,
                  ),
                ),
              ),
              const Icon(Icons.favorite_border, size: 20),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 14),
              const SizedBox(width: 4),
              Text(place.location, style: const TextStyle(fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nrs ${place.price} / person',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text('☆ ${place.rating}'),
            ],
          ),
        ],
      ),
    );
  }
}
