import 'package:flutter/material.dart';

// Data model object produk laptop
class Laptop {
  final String name;
  final String description;
  final int price; // harga dalam USD
  final String image; 

  Laptop(this.name, this.description, this.price, this.image);

  static List<Laptop> getLaptopList() {
    List<Laptop> items = <Laptop>[];
    items.add(Laptop(
      "MacBook Pro 16\"", 
      "Apple M3 Max, 36GB RAM, 1TB SSD", 
      3499, 
      "https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=500"
    ));
    items.add(Laptop(
      "Dell XPS 15", 
      "Intel Core i9, 32GB RAM, RTX 4070", 
      2499, 
      "https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=500"
    ));
    items.add(Laptop(
      "Lenovo ThinkPad X1", 
      "Intel Core i7, 16GB RAM, 512GB SSD", 
      1899, 
      "https://images.unsplash.com/photo-1603302576837-37561b2e2302?w=500"
    ));
    items.add(Laptop(
      "ASUS ROG Zephyrus", 
      "AMD Ryzen 9, 32GB RAM, RTX 4080", 
      2799, 
      "https://images.unsplash.com/photo-1593640408182-31c70c8268f5?w=500"
    ));
    return items;
  }
}

class LaptopBox extends StatelessWidget {
  final Laptop item;
  final int rating;
  final ValueChanged<int> onRatingChanged;

  const LaptopBox({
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
                child: Image.network(
                  item.image,
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.laptop, size: 50, color: Colors.grey),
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
                    Text("Harga: \$${item.price}"),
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

class LaptopPage extends StatefulWidget {
  final Laptop item;
  final int rating;
  final ValueChanged<int> onRatingChanged;

  const LaptopPage({
    super.key,
    required this.item,
    required this.rating,
    required this.onRatingChanged,
  });

  @override
  State<LaptopPage> createState() => _LaptopPageState();
}

class _LaptopPageState extends State<LaptopPage> {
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
                child: Image.network(
                  item.image,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.laptop, size: 80, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(item.description),
            Text("Harga: \$${item.price}"),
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

// UI Rating Box (Task 5.b: 3 Bintang max in screenshot, but we keep 5 or 3. The screenshot shows 3 stars. Let's make it 3 stars)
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
      // Membuat 3 Bintang seperti di screenshot
      children: List.generate(3, (index) {
        int starIndex = index + 1;
        return IconButton(
          icon: Icon(
            rating >= starIndex ? Icons.star : Icons.star_border,
            size: size,
          ),
          color: Colors.orange,
          onPressed: () => onRatingChanged(starIndex),
        );
      }),
    );
  }
}

// Page Utama List Data
class LaptopRatingPage extends StatefulWidget {
  const LaptopRatingPage({super.key});

  @override
  State<LaptopRatingPage> createState() => _LaptopRatingPageState();
}

class _LaptopRatingPageState extends State<LaptopRatingPage> {
  final items = Laptop.getLaptopList();
  final Map<String, int> ratings = {}; // key: laptop.name

  void setRating(String name, int rating) {
    setState(() {
      ratings[name] = rating;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Navigation')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
            child: LaptopBox(
              item: item,
              rating: ratings[item.name] ?? 0,
              onRatingChanged: (rating) => setRating(item.name, rating),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LaptopPage(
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
