import 'package:flutter/material.dart';

class CategoryDetailPage extends StatefulWidget {
  final String categoryName;
  final IconData categoryIcon;
  final Color categoryColor;

  const CategoryDetailPage({
    super.key,
    required this.categoryName,
    required this.categoryIcon,
    required this.categoryColor,
  });

  @override
  State<CategoryDetailPage> createState() => _CategoryDetailPageState();
}

class _CategoryDetailPageState extends State<CategoryDetailPage> {
  // Data feed berdasarkan kategori
  late List<FeedItem> _feedItems;

  @override
  void initState() {
    super.initState();
    _feedItems = _getFeedByCategory(widget.categoryName);
  }

  List<FeedItem> _getFeedByCategory(String category) {
    switch (category) {
      case 'Alam':
        return [
          FeedItem(
            id: '1',
            image: 'assets/images/bromodetail.jpg',
            title: 'Sunrise di Gunung Bromo',
            location: 'Probolinggo, Jawa Timur',
            description:
                'Pemandangan sunrise yang memukau dari puncak Gunung Bromo. Pengalaman yang tak terlupakan!',
            likes: 1234,
            comments: 89,
          ),
          FeedItem(
            id: '2',
            image: 'assets/images/cobanrondo.jpg',
            title: 'Air Terjun Coban Rondo',
            location: 'Malang, Jawa Timur',
            description:
                'Air terjun yang sejuk dengan pemandangan alam yang asri. Cocok untuk keluarga!',
            likes: 892,
            comments: 45,
          ),
          FeedItem(
            id: '3',
            image: 'assets/images/kawah.jpg',
            title: 'Kawah Bromo',
            location: 'Probolinggo, Jawa Timur',
            description:
                'Keindahan kawah Bromo yang masih aktif. Sensasi petualangan yang menantang!',
            likes: 2341,
            comments: 156,
          ),
          FeedItem(
            id: '4',
            image: 'assets/images/selecta.jpg',
            title: 'Taman Selecta',
            location: 'Batu, Malang',
            description:
                'Taman bunga yang indah dengan berbagai koleksi tanaman hias. Udara sejuk dan pemandangan menawan!',
            likes: 756,
            comments: 34,
          ),
        ];
      case 'Edukasi':
        return [
          FeedItem(
            id: '5',
            image: 'assets/images/museumangkut.jpg',
            title: 'Museum Angkut',
            location: 'Batu, Malang',
            description:
                'Museum transportasi terlengkap di Asia Tenggara. Cocok untuk edukasi anak-anak!',
            likes: 1567,
            comments: 98,
          ),
          FeedItem(
            id: '6',
            image: 'assets/images/kampungwarnawarni.jpg',
            title: 'Kampung Warna-Warni Jodipan',
            location: 'Malang, Jawa Timur',
            description:
                'Belajar tentang revitalisasi kampung melalui seni mural. Inspiratif!',
            likes: 2103,
            comments: 187,
          ),
          FeedItem(
            id: '7',
            image: 'assets/images/ecogreen.jpg',
            title: 'Eco Green Park',
            location: 'Batu, Malang',
            description:
                'Taman wisata edukasi dengan berbagai wahana pembelajaran lingkungan. Seru dan edukatif!',
            likes: 934,
            comments: 56,
          ),
        ];
      case 'Kuliner':
        return [
          FeedItem(
            id: '8',
            image: 'assets/images/bakso.jpg',
            title: 'Bakso Malang Legendaris',
            location: 'Malang, Jawa Timur',
            description:
                'Bakso dengan kuah gurih dan isian yang melimpah. Wajib dicoba!',
            likes: 3421,
            comments: 234,
          ),
          FeedItem(
            id: '9',
            image: 'assets/images/rawon.jpg',
            title: 'Rawon Setan',
            location: 'Malang, Jawa Timur',
            description:
                'Rawon dengan kuah hitam pekat yang nikmat. Pedas dan menggugah selera!',
            likes: 2876,
            comments: 178,
          ),
          FeedItem(
            id: '10',
            image: 'assets/images/makanan3.jpg',
            title: 'Cwie Mie Malang',
            location: 'Malang, Jawa Timur',
            description:
                'Mie khas Malang dengan topping pangsit dan bakso. Legendaris sejak 1958!',
            likes: 1987,
            comments: 145,
          ),
        ];
      case 'Spot Foto':
        return [
          FeedItem(
            id: '11',
            image: 'assets/images/kampungwarnawarni.jpg',
            title: 'Kampung Warna-Warni',
            location: 'Malang, Jawa Timur',
            description:
                'Spot foto instagramable dengan latar belakang rumah warna-warni. Aesthetic banget!',
            likes: 4532,
            comments: 312,
          ),
          FeedItem(
            id: '12',
            image: 'assets/images/selecta.jpg',
            title: 'Taman Bunga Selecta',
            location: 'Batu, Malang',
            description:
                'Taman bunga dengan berbagai spot foto cantik. Perfect untuk pre-wedding!',
            likes: 3124,
            comments: 267,
          ),
          FeedItem(
            id: '13',
            image: 'assets/images/cobanrondo.jpg',
            title: 'Coban Rondo Waterfall',
            location: 'Malang, Jawa Timur',
            description:
                'Air terjun dengan pemandangan yang dramatis. Spot foto yang menakjubkan!',
            likes: 2891,
            comments: 198,
          ),
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// APP BAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: widget.categoryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Icon(widget.categoryIcon, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'Kategori ${widget.categoryName}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Filter akan segera hadir!')),
              );
            },
          ),
        ],
      ),

      /// BODY - FEED LIST
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: _feedItems.length,
        itemBuilder: (context, index) {
          return FeedCard(
            feedItem: _feedItems[index],
            categoryColor: widget.categoryColor,
          );
        },
      ),
    );
  }
}

/// MODEL DATA FEED
class FeedItem {
  final String id;
  final String image;
  final String title;
  final String location;
  final String description;
  int likes;
  int comments;
  bool isLiked;

  FeedItem({
    required this.id,
    required this.image,
    required this.title,
    required this.location,
    required this.description,
    required this.likes,
    required this.comments,
    this.isLiked = false,
  });
}

/// FEED CARD WIDGET
class FeedCard extends StatefulWidget {
  final FeedItem feedItem;
  final Color categoryColor;

  const FeedCard({
    super.key,
    required this.feedItem,
    required this.categoryColor,
  });

  @override
  State<FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<FeedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _likeAnimationController;
  late Animation<double> _likeAnimation;

  @override
  void initState() {
    super.initState();
    _likeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    _likeAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(
        parent: _likeAnimationController,
        curve: Curves.elasticOut,
      ),
    );
  }

  @override
  void dispose() {
    _likeAnimationController.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() {
      if (widget.feedItem.isLiked) {
        widget.feedItem.likes--;
        widget.feedItem.isLiked = false;
      } else {
        widget.feedItem.likes++;
        widget.feedItem.isLiked = true;
        _likeAnimationController.forward().then((_) {
          _likeAnimationController.reverse();
        });
      }
    });
  }

  void _showComments() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => CommentSheet(feedItem: widget.feedItem),
    );
  }

  void _shareContent() {
    // Alternatif sederhana tanpa package share_plus
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Bagikan'),
        content: Text(
          '🌟 ${widget.feedItem.title}\n📍 ${widget.feedItem.location}\n\n${widget.feedItem.description}\n\n#WisataKu #Malang',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Link disalin! (Demo)')),
              );
            },
            child: const Text('Salin'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20, left: 16, right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// HEADER (Location)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: widget.categoryColor.withValues(alpha: 0.2),
                  child: Icon(
                    Icons.location_on,
                    color: widget.categoryColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.feedItem.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        widget.feedItem.location,
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert),
                  onPressed: () {
                    // TODO: Show more options
                  },
                ),
              ],
            ),
          ),

          /// IMAGE
          ClipRRect(
            borderRadius: BorderRadius.circular(0),
            child: Image.asset(
              widget.feedItem.image,
              width: double.infinity,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),

          /// ACTION BUTTONS (Like, Comment, Share)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                /// LIKE BUTTON
                ScaleTransition(
                  scale: _likeAnimation,
                  child: IconButton(
                    icon: Icon(
                      widget.feedItem.isLiked
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: widget.feedItem.isLiked
                          ? Colors.red
                          : Colors.grey[700],
                    ),
                    onPressed: _toggleLike,
                  ),
                ),
                Text(
                  _formatNumber(widget.feedItem.likes),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 16),

                /// COMMENT BUTTON
                IconButton(
                  icon: Icon(Icons.comment_outlined, color: Colors.grey[700]),
                  onPressed: _showComments,
                ),
                Text(
                  _formatNumber(widget.feedItem.comments),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const Spacer(),

                /// SHARE BUTTON
                IconButton(
                  icon: Icon(Icons.share_outlined, color: Colors.grey[700]),
                  onPressed: _shareContent,
                ),
              ],
            ),
          ),

          /// DESCRIPTION
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              widget.feedItem.description,
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}k';
    }
    return number.toString();
  }
}

/// COMMENT SHEET
class CommentSheet extends StatefulWidget {
  final FeedItem feedItem;

  const CommentSheet({super.key, required this.feedItem});

  @override
  State<CommentSheet> createState() => _CommentSheetState();
}

class _CommentSheetState extends State<CommentSheet> {
  final TextEditingController _commentController = TextEditingController();
  final List<Comment> _comments = [
    Comment(
      username: 'Budi Santoso',
      avatar: '👨',
      comment: 'Keren banget! Kapan-kapan ke sini ah',
      timeAgo: '2 jam yang lalu',
    ),
    Comment(
      username: 'Siti Rahma',
      avatar: '👩',
      comment: 'Pemandangannya indah sekali 😍',
      timeAgo: '5 jam yang lalu',
    ),
    Comment(
      username: 'Ahmad Fauzi',
      avatar: '👨‍💼',
      comment: 'Rekomendasi banget buat liburan keluarga!',
      timeAgo: '1 hari yang lalu',
    ),
  ];

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _addComment() {
    if (_commentController.text.trim().isNotEmpty) {
      setState(() {
        _comments.insert(
          0,
          Comment(
            username: 'Kamu',
            avatar: '😊',
            comment: _commentController.text,
            timeAgo: 'Baru saja',
          ),
        );
        widget.feedItem.comments++;
      });
      _commentController.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        children: [
          /// HEADER
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Komentar (${_comments.length})',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          /// COMMENTS LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _comments.length,
              itemBuilder: (context, index) {
                final comment = _comments[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.blue[100],
                        child: Text(
                          comment.avatar,
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              comment.username,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              comment.comment,
                              style: const TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              comment.timeAgo,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          /// COMMENT INPUT
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: 'Tulis komentar...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white, size: 20),
                    onPressed: _addComment,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// COMMENT MODEL
class Comment {
  final String username;
  final String avatar;
  final String comment;
  final String timeAgo;

  Comment({
    required this.username,
    required this.avatar,
    required this.comment,
    required this.timeAgo,
  });
}
