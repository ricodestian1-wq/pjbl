import 'package:flutter/material.dart';
import 'bromo.dart';
import 'quis.dart';
import 'notavailablepage.dart';
import 'explorepage.dart';
import 'profilepage.dart';
import 'Categorypage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  // List of pages untuk navigation
  final List<Widget> _pages = [
    const HomeContent(),
    const ExplorePage(),
    const QuizPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Eksplor'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Quiz'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

/// HOME CONTENT (halaman utama)
class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  final TextEditingController _searchController = TextEditingController();
  List<DestinationData> _searchResults = [];
  bool _isSearching = false;

  // Data destinasi lengkap dengan routing
  final List<DestinationData> _allDestinations = [
    DestinationData(
      name: 'Gunung Bromo',
      keywords: ['bromo', 'gunung', 'gunung bromo', 'sunrise'],
      image: 'assets/images/bromo.png',
      rating: '4.9',
      routeBuilder: (context) => const BromoDetailPage(),
    ),
    DestinationData(
      name: 'Kampung Warna-Warni',
      keywords: ['kampung', 'warna', 'warni', 'kampung warna-warni', 'jodipan'],
      image: 'assets/images/kampungwarnawarni.jpg',
      rating: '4.7',
      routeBuilder: (context) => const QuizPage(),
    ),
    DestinationData(
      name: 'Coban Rondo',
      keywords: ['coban', 'rondo', 'coban rondo', 'air terjun'],
      image: 'assets/images/bromo.png',
      rating: '4.8',
      routeBuilder: (context) => const QuizPage(),
    ),
    DestinationData(
      name: 'Taman Selecta',
      keywords: ['taman', 'selecta', 'taman selecta', 'bunga'],
      image: 'assets/images/selecta.jpg',
      rating: '4.6',
      routeBuilder: (context) => const NotAvailablePage(),
    ),
    DestinationData(
      name: 'Tumpak Sewu',
      keywords: ['tumpak', 'sewu', 'tumpak sewu', 'air terjun'],
      image: 'assets/images/bromo.png',
      rating: '4.9',
      routeBuilder: (context) => const NotAvailablePage(),
    ),
  ];

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _searchResults = [];
      });
      return;
    }

    final lowerQuery = query.toLowerCase();
    final results = _allDestinations.where((destination) {
      return destination.keywords.any(
        (keyword) => keyword.contains(lowerQuery),
      );
    }).toList();

    setState(() {
      _isSearching = true;
      _searchResults = results;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// APP BAR (modern gradient)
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
          'WisataKu',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.notifications),
          ),
        ],
      ),

      /// BODY
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// HEADER + SEARCH + BANNER
            Container(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.lightBlueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Explore Malang',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Temukan destinasi favoritmu dengan cara seru ✨',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 20),

                  /// SEARCH BAR (FUNCTIONAL)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: _performSearch,
                      decoration: InputDecoration(
                        icon: const Icon(Icons.search),
                        hintText: 'Cari wisata favoritmu...',
                        border: InputBorder.none,
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 20),
                                onPressed: () {
                                  _searchController.clear();
                                  _performSearch('');
                                },
                              )
                            : null,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// BANNER
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage('assets/images/utama.jpg'),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.black.withOpacity(0.25),
                    ),
                    child: const Center(
                      child: Text(
                        'Liburan Lebih Seru\nBersama WisataKu',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// SEARCH RESULTS (jika ada pencarian)
            if (_isSearching) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  _searchResults.isEmpty
                      ? 'Tidak ada hasil untuk "${_searchController.text}"'
                      : 'Hasil pencarian (${_searchResults.length})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              if (_searchResults.isEmpty)
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: Center(
                    child: Column(
                      children: const [
                        Icon(Icons.search_off, size: 64, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          'Coba kata kunci lain',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: _searchResults
                        .map(
                          (dest) => SearchResultCard(
                            destination: dest,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: dest.routeBuilder),
                              );
                            },
                          ),
                        )
                        .toList(),
                  ),
                ),
              const SizedBox(height: 24),
            ],

            /// DESTINASI POPULER (hidden saat searching)
            if (!_isSearching) ...[
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Destinasi Populer',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 185,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    DestinationCard(
                      image: 'assets/images/bromodetail.jpg',
                      name: 'Gunung Bromo',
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
                    DestinationCard(
                      image: 'assets/images/kampungwarnawarni.jpg',
                      name: 'Kampung Warna-Warni',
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
                    DestinationCard(
                      image: 'assets/images/cobanrondo.jpg',
                      name: 'Coban Rondo',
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
                  ],
                ),
              ),
              const SizedBox(height: 24),

              /// QUIZ CARD
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [Colors.orange, Colors.deepOrange],
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.quiz, color: Colors.white, size: 50),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Quiz Wisata Malang',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'Uji pengetahuanmu & dapatkan poin!',
                              style: TextStyle(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.deepOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const QuizPage(),
                            ),
                          );
                        },
                        child: const Text('Mulai'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              /// REKOMENDASI
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Rekomendasi Minggu Ini',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    RecommendationItem(
                      icon: Icons.park,
                      title: 'Bromo',
                      subtitle: 'Wisata keluarga & berkuda',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BromoDetailPage(),
                          ),
                        );
                      },
                    ),
                    RecommendationItem(
                      icon: Icons.waterfall_chart,
                      title: 'Tumpak Sewu',
                      subtitle: 'Air terjun ikonik Malang',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NotAvailablePage(),
                          ),
                        );
                      },
                    ),
                    RecommendationItem(
                      icon: Icons.restaurant,
                      title: 'Kuliner Malang',
                      subtitle: 'Bakso, rawon, jajanan',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CategoryDetailPage(
                              categoryName: 'Kuliner',
                              categoryIcon: Icons.restaurant,
                              categoryColor: Colors.orange,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              /// KATEGORI (UPDATED - FUNCTIONAL)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Kategori Wisata',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CategoryItem(
                      icon: Icons.landscape,
                      label: 'Alam',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CategoryDetailPage(
                              categoryName: 'Alam',
                              categoryIcon: Icons.landscape,
                              categoryColor: Colors.green,
                            ),
                          ),
                        );
                      },
                    ),
                    CategoryItem(
                      icon: Icons.school,
                      label: 'Edukasi',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CategoryDetailPage(
                              categoryName: 'Edukasi',
                              categoryIcon: Icons.school,
                              categoryColor: Colors.purple,
                            ),
                          ),
                        );
                      },
                    ),
                    CategoryItem(
                      icon: Icons.restaurant,
                      label: 'Kuliner',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CategoryDetailPage(
                              categoryName: 'Kuliner',
                              categoryIcon: Icons.restaurant,
                              categoryColor: Colors.orange,
                            ),
                          ),
                        );
                      },
                    ),
                    CategoryItem(
                      icon: Icons.camera_alt,
                      label: 'Spot Foto',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CategoryDetailPage(
                              categoryName: 'Spot Foto',
                              categoryIcon: Icons.camera_alt,
                              categoryColor: Colors.pink,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              /// FOOTER
              const Center(
                child: Text(
                  '© 2026 WisataKu • Jelajahi Malang',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ],
        ),
      ),
    );
  }
}

/// MODEL DATA DESTINASI
class DestinationData {
  final String name;
  final List<String> keywords;
  final String image;
  final String rating;
  final Widget Function(BuildContext) routeBuilder;

  DestinationData({
    required this.name,
    required this.keywords,
    required this.image,
    required this.rating,
    required this.routeBuilder,
  });
}

/// SEARCH RESULT CARD
class SearchResultCard extends StatelessWidget {
  final DestinationData destination;
  final VoidCallback onTap;

  const SearchResultCard({
    super.key,
    required this.destination,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                destination.image,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        destination.rating,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

/// DESTINATION CARD
class DestinationCard extends StatelessWidget {
  final String image;
  final String name;
  final String rating;
  final VoidCallback? onTap;

  const DestinationCard({
    super.key,
    required this.image,
    required this.name,
    required this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        margin: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 6),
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
                height: 110,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// REKOMENDASI ITEM
class RecommendationItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const RecommendationItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, size: 32, color: Colors.blue),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(subtitle, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// CATEGORY ITEM
class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blue.shade100,
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
