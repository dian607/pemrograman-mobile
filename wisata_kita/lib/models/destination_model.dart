class Destination {
  final int? id;
  final String name;
  final String description;
  final String location;
  final String imageUrl;
  final double rating;
  final double price;     // Tambahan: Harga
  final String category;  // Tambahan: Kategori (Semua, Populer, Baru, Rekomendasi)

  Destination({
    this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.price,
    required this.category,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'location': location,
      'imageUrl': imageUrl,
      'rating': rating,
      'price': price,
      'category': category,
    };
  }

  factory Destination.fromMap(Map<String, dynamic> map) {
    return Destination(
      id: map['id'],
      name: map['name'],
      description: map['description'],
      location: map['location'],
      imageUrl: map['imageUrl'],
      rating: (map['rating'] is int) ? (map['rating'] as int).toDouble() : map['rating'],
      price: (map['price'] is int) ? (map['price'] as int).toDouble() : map['price'],
      category: map['category'] ?? 'Baru', // Default kalo null
    );
  }
}