import 'package:flutter/material.dart';
import 'bromo.dart';
import 'notavailablepage.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.lightBlueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Eksplor Wisata',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text(
                'Jelajahi Semua Destinasi',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Temukan tempat wisata menarik di Malang',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),

              /// Grid Destinasi
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.75,
                children: [
                  ExploreCard(
                    image: 'assets/images/bromodetail.jpg',
                    title: 'Gunung Bromo',
                    category: 'Alam',
                    rating: '4.9',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const BromoDetailPage(),
                        ),
                      );
                    },
                  ),
                  ExploreCard(
                    image: 'assets/images/kampungwarnawarni.jpg',
                    title: 'Kampung Warna-Warni',
                    category: 'Spot Foto',
                    rating: '4.7',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotAvailablePage(),
                        ),
                      );
                    },
                  ),
                  ExploreCard(
                    image: 'assets/images/cobanrondo.jpg',
                    title: 'Coban Rondo',
                    category: 'Air Terjun',
                    rating: '4.8',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotAvailablePage(),
                        ),
                      );
                    },
                  ),
                  ExploreCard(
                    image: 'assets/images/selecta.jpg',
                    title: 'Taman Selecta',
                    category: 'Taman',
                    rating: '4.6',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotAvailablePage(),
                        ),
                      );
                    },
                  ),
                  ExploreCard(
                    image: 'assets/images/tumpaksewu.jpeg',
                    title: 'Tumpak Sewu',
                    category: 'Air Terjun',
                    rating: '4.9',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotAvailablePage(),
                        ),
                      );
                    },
                  ),
                  ExploreCard(
                    image: 'assets/images/jatimpark2.jpg',
                    title: 'Jatim Park 2',
                    category: 'Edukasi',
                    rating: '4.7',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotAvailablePage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExploreCard extends StatelessWidget {
  final String image;
  final String title;
  final String category;
  final String rating;
  final VoidCallback onTap;

  const ExploreCard({
    super.key,
    required this.image,
    required this.title,
    required this.category,
    required this.rating,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.asset(
                image,
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    category,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        rating,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
