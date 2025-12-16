import 'dart:convert';
import '../models/destination_model.dart';

class ApiService {
  // Simulasi data dengan URL Gambar yang Stabil (High Quality)
  final String _mockJsonData = '''
  [
    {
      "name": "Pantai Kuta",
      "description": "Nikmati keindahan matahari terbenam yang legendaris di Pantai Kuta. Tempat yang sempurna untuk berselancar bagi pemula, berjemur, atau sekadar menikmati suasana pantai yang hidup. Dikelilingi oleh pusat perbelanjaan dan restoran.",
      "location": "Bali",
      "imageUrl": "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80",
      "rating": 4.8,
      "price": 2500000.0,
      "category": "Populer"
    },
    {
      "name": "Candi Borobudur",
      "description": "Candi Buddha terbesar di dunia yang dibangun pada abad ke-9. Rasakan kedamaian spiritual dan saksikan kemegahan arsitektur kuno di tengah pemandangan pegunungan yang menakjubkan.",
      "location": "Jawa Tengah",
      "imageUrl": "https://images.unsplash.com/photo-1628488321124-762f928e46bc?auto=format&fit=crop&w=800&q=80",
      "rating": 5.0,
      "price": 5000000.0,
      "category": "Rekomendasi"
    },
    {
      "name": "Gunung Bromo",
      "description": "Petualangan tak terlupakan menanti di Gunung Bromo. Saksikan matahari terbit dari Penanjakan dan jelajahi kawah aktif serta lautan pasir berbisik yang luas.",
      "location": "Jawa Timur",
      "imageUrl": "https://images.unsplash.com/photo-1588668214407-6ea9a6d8c272?auto=format&fit=crop&w=800&q=80",
      "rating": 4.9,
      "price": 3500000.0,
      "category": "Populer"
    },
    {
      "name": "Raja Ampat",
      "description": "Surga dunia nyata di Papua. Raja Ampat menawarkan pengalaman menyelam terbaik dunia dengan terumbu karang yang masih asli dan keanekaragaman hayati laut yang luar biasa.",
      "location": "Papua Barat",
      "imageUrl": "https://images.unsplash.com/photo-1516690561799-46d8f74f9dab?auto=format&fit=crop&w=800&q=80",
      "rating": 5.0,
      "price": 1500000.0,
      "category": "Rekomendasi"
    },
    {
      "name": "Pink Beach",
      "description": "Salah satu dari sedikit pantai berpasir merah muda di dunia. Terletak di kawasan Taman Nasional Komodo, tempat ini menawarkan pemandangan unik dan air jernih untuk snorkeling.",
      "location": "Nusa Tenggara Timur",
      "imageUrl": "https://images.unsplash.com/photo-1505881402582-c5bc11054f91?auto=format&fit=crop&w=800&q=80",
      "rating": 4.7,
      "price": 2500000.0,
      "category": "Baru"
    },
    {
      "name": "Danau Toba",
      "description": "Danau vulkanik terbesar di dunia. Kunjungi Pulau Samosir di tengah danau, pelajari budaya Batak yang kaya, dan nikmati udara sejuk pegunungan.",
      "location": "Sumatera Utara",
      "imageUrl": "https://images.unsplash.com/photo-1555852526-a0b73c4b5740?auto=format&fit=crop&w=800&q=80",
      "rating": 4.6,
      "price": 2000000.0,
      "category": "Populer"
    }
  ]
  ''';

  Future<List<Destination>> fetchDestinations() async {
    await Future.delayed(const Duration(milliseconds: 1000));
    List<dynamic> body = jsonDecode(_mockJsonData);
    List<Destination> destinations = body.map((dynamic item) => Destination.fromMap(item)).toList();
    return destinations;
  }
}