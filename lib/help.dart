import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<FAQItem> faqItems = [
      FAQItem(
        question: 'Bagaimana cara mencari destinasi wisata?',
        answer:
            'Anda dapat menggunakan fitur pencarian di halaman utama dengan mengetikkan nama destinasi atau kata kunci. Anda juga bisa menjelajahi berdasarkan kategori seperti Alam, Edukasi, Kuliner, atau Spot Foto.',
      ),
      FAQItem(
        question: 'Bagaimana cara menyimpan destinasi favorit?',
        answer:
            'Tap icon bookmark (🔖) pada halaman detail destinasi untuk menyimpannya ke favorit. Anda dapat melihat semua favorit di menu Profil > Destinasi Favorit.',
      ),
      FAQItem(
        question: 'Apa itu poin dan bagaimana cara mendapatkannya?',
        answer:
            'Poin adalah reward yang Anda dapatkan dari berbagai aktivitas seperti:\n• Mengunjungi destinasi baru\n• Menyelesaikan quiz\n• Memberikan review\n• Upload foto destinasi\n\nPoin dapat ditukar dengan berbagai hadiah menarik!',
      ),
      FAQItem(
        question: 'Bagaimana cara mengikuti quiz?',
        answer:
            'Buka tab Quiz di menu navigasi bawah. Pilih quiz yang tersedia dan jawab semua pertanyaan. Anda akan mendapatkan poin berdasarkan jawaban yang benar.',
      ),
      FAQItem(
        question: 'Bagaimana cara memberikan review destinasi?',
        answer:
            'Setelah mengunjungi destinasi, buka halaman detail destinasi tersebut dan tap tombol "Tulis Review". Berikan rating bintang dan tulis pengalaman Anda.',
      ),
      FAQItem(
        question: 'Apakah aplikasi ini gratis?',
        answer:
            'Ya, WisataKu 100% gratis untuk digunakan. Semua fitur dapat diakses tanpa biaya apapun.',
      ),
      FAQItem(
        question: 'Bagaimana cara mengubah profil saya?',
        answer:
            'Buka menu Profil, kemudian tap Pengaturan > Edit Profil. Anda dapat mengubah nama, email, dan foto profil.',
      ),
      FAQItem(
        question: 'Bagaimana jika saya lupa password?',
        answer:
            'Di halaman login, tap "Lupa Password". Masukkan email Anda dan kami akan mengirimkan link untuk reset password.',
      ),
      FAQItem(
        question: 'Apakah data saya aman?',
        answer:
            'Kami sangat menjaga privasi dan keamanan data Anda. Semua informasi disimpan dengan enkripsi dan tidak akan dibagikan kepada pihak ketiga tanpa izin Anda.',
      ),
      FAQItem(
        question: 'Bagaimana cara menghubungi customer service?',
        answer:
            'Anda dapat menghubungi kami melalui:\n• Email: support@wisataku.com\n• WhatsApp: +62 812-3456-7890\n• Instagram: @wisataku.official\n\nKami siap membantu Anda!',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Bantuan & FAQ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.lightBlueAccent],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  const Icon(Icons.help_outline, size: 60, color: Colors.white),
                  const SizedBox(height: 12),
                  const Text(
                    'Pusat Bantuan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Temukan jawaban dari pertanyaan Anda',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// Contact Support Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.orange, Colors.deepOrange],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.headset_mic,
                      color: Colors.white,
                      size: 40,
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Butuh Bantuan?',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Hubungi tim support kami',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        _showContactDialog(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.deepOrange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text('Kontak'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// FAQ Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Pertanyaan Umum',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// FAQ List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: faqItems.map((faq) => FAQCard(faq: faq)).toList(),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  static void _showContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hubungi Kami'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContactItem(
              icon: Icons.email,
              label: 'Email',
              value: 'support@wisataku.com',
            ),
            const SizedBox(height: 12),
            _buildContactItem(
              icon: Icons.phone,
              label: 'WhatsApp',
              value: '+62 812-3456-7890',
            ),
            const SizedBox(height: 12),
            _buildContactItem(
              icon: Icons.camera_alt,
              label: 'Instagram',
              value: '@wisataku.official',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  static Widget _buildContactItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue, size: 20),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(
              value,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});
}

class FAQCard extends StatefulWidget {
  final FAQItem faq;

  const FAQCard({super.key, required this.faq});

  @override
  State<FAQCard> createState() => _FAQCardState();
}

class _FAQCardState extends State<FAQCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.help_outline, color: Colors.blue, size: 20),
          ),
          title: Text(
            widget.faq.question,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          trailing: Icon(
            _isExpanded ? Icons.expand_less : Icons.expand_more,
            color: Colors.grey,
          ),
          onExpansionChanged: (expanded) {
            setState(() {
              _isExpanded = expanded;
            });
          },
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(56, 0, 16, 16),
              child: Text(
                widget.faq.answer,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[700],
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
