import 'package:flutter/material.dart';

// Data model object produk pariwisata
class Pariwisata {
  final String name;
  final String description;
  final int price; // harga tiket
  final String image; 

  Pariwisata(this.name, this.description, this.price, this.image);

  static List<Pariwisata> getPariwisataList() {
    List<Pariwisata> items = <Pariwisata>[];
    items.add(Pariwisata("Danau Toba", "Wisata alam danau vulkanik", 50000, "Danau_toba.png"));
    items.add(Pariwisata("Candi Borobudur", "Candi Buddha terbesar di dunia", 75000, "The_Great_of_Borobudur_Temple.jpg"));
    items.add(Pariwisata("Raja Ampat", "Surga diving di Papua", 250000, "raja_ampat.png"));
    items.add(Pariwisata("Gunung Bromo", "Pemandangan sunrise yang indah", 35000, "bromo.png"));
    items.add(Pariwisata("Pantai Kuta", "Pantai berpasir putih di Bali", 10000, "kuta.png"));
    items.add(Pariwisata("Taman Safari", "Kebun binatang interaktif", 150000, "taman_safari.png"));
    return items;
  }
}

class PariwisataBox extends StatelessWidget {
  final Pariwisata item;
  final int rating;
  final ValueChanged<int> onRatingChanged;

  const PariwisataBox({
    super.key,
    required this.item,
    required this.rating,
    required this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      height: 150,
      child: Card(
        child: Row(
          children: [
            Container(
              width: 150,
              color: Colors.grey[200],
              child: Center(
                child: Image.asset(
                  'assets/image/${item.image}',
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported, size: 50, color: Colors.grey),
                ),
              ),
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(item.description),
                    Text("Tiket: Rp ${item.price}"),
                    RatingBox(
                      rating: rating,
                      onRatingChanged: onRatingChanged,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PariwisataPage extends StatefulWidget {
  final Pariwisata item;
  final int rating;
  final ValueChanged<int> onRatingChanged;

  const PariwisataPage({
    super.key,
    required this.item,
    required this.rating,
    required this.onRatingChanged,
  });

  @override
  State<PariwisataPage> createState() => _PariwisataPageState();
}

class _PariwisataPageState extends State<PariwisataPage> {
  late int _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.rating;
  }

  void _handleRatingChanged(int newRating) {
    setState(() {
      _rating = newRating;
    });
    widget.onRatingChanged(newRating);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[200],
              child: Center(
                child: Image.asset(
                  'assets/image/${item.image}',
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.image_not_supported, size: 80, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(item.description),
            Text("Tiket: Rp ${item.price}"),
            const SizedBox(height: 16),
            const Text("Beri Rating:", style: TextStyle(fontWeight: FontWeight.bold)),
            RatingBox(
              rating: _rating,
              onRatingChanged: _handleRatingChanged,
            ),
          ],
        ),
      ),
    );
  }
}

// UI Rating Box (Task 5.b: 5 Bintang)
class RatingBox extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onRatingChanged;

  const RatingBox({
    super.key,
    required this.rating,
    required this.onRatingChanged,
  });

  @override
  Widget build(BuildContext context) {
    double size = 25;
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      // Membuat 5 Bintang
      children: List.generate(5, (index) {
        int starIndex = index + 1;
        return IconButton(
          icon: Icon(
            rating >= starIndex ? Icons.star : Icons.star_border,
            size: size,
          ),
          color: Colors.yellow[800],
          onPressed: () => onRatingChanged(starIndex),
        );
      }),
    );
  }
}

// Page Utama List Data
class PariwisataRatingPage extends StatefulWidget {
  const PariwisataRatingPage({super.key});

  @override
  State<PariwisataRatingPage> createState() => _PariwisataRatingPageState();
}

class _PariwisataRatingPageState extends State<PariwisataRatingPage> {
  final items = Pariwisata.getPariwisataList();
  final Map<String, int> ratings = {}; // key: pariwisata.name

  void setRating(String name, int rating) {
    setState(() {
      ratings[name] = rating;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wisata Navigation (5 Bintang)')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            child: PariwisataBox(
              item: item,
              rating: ratings[item.name] ?? 0,
              onRatingChanged: (rating) => setRating(item.name, rating),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PariwisataPage(
                    item: item,
                    rating: ratings[item.name] ?? 0,
                    onRatingChanged: (rating) => setRating(item.name, rating),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
