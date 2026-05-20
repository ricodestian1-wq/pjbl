import 'package:flutter/material.dart';

class AchievementPage extends StatelessWidget {
  const AchievementPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Achievement> achievements = [
      Achievement(
        icon: Icons.explore,
        title: 'Penjelajah Pemula',
        description: 'Kunjungi 5 destinasi berbeda',
        isUnlocked: true,
        color: Colors.blue,
        progress: 5,
        target: 5,
      ),
      Achievement(
        icon: Icons.camera_alt,
        title: 'Fotografer Handal',
        description: 'Upload 10 foto destinasi',
        isUnlocked: true,
        color: Colors.purple,
        progress: 10,
        target: 10,
      ),
      Achievement(
        icon: Icons.emoji_events,
        title: 'Kolektor Quiz',
        description: 'Selesaikan 20 quiz dengan sempurna',
        isUnlocked: true,
        color: Colors.orange,
        progress: 20,
        target: 20,
      ),
      Achievement(
        icon: Icons.favorite,
        title: 'Pecinta Wisata',
        description: 'Simpan 15 destinasi favorit',
        isUnlocked: true,
        color: Colors.red,
        progress: 15,
        target: 15,
      ),
      Achievement(
        icon: Icons.star,
        title: 'Reviewer Aktif',
        description: 'Berikan 25 review',
        isUnlocked: true,
        color: Colors.amber,
        progress: 25,
        target: 25,
      ),
      Achievement(
        icon: Icons.landscape,
        title: 'Petualang Sejati',
        description: 'Kunjungi 50 destinasi',
        isUnlocked: false,
        color: Colors.green,
        progress: 12,
        target: 50,
      ),
      Achievement(
        icon: Icons.military_tech,
        title: 'Master Explorer',
        description: 'Kunjungi 100 destinasi',
        isUnlocked: false,
        color: Colors.deepPurple,
        progress: 12,
        target: 100,
      ),
      Achievement(
        icon: Icons.workspace_premium,
        title: 'Legendaris',
        description: 'Raih semua badge lainnya',
        isUnlocked: false,
        color: Colors.deepOrange,
        progress: 5,
        target: 7,
      ),
    ];

    final unlockedCount = achievements.where((a) => a.isUnlocked).length;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.orange,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Pencapaian',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          /// Header Stats
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.orange, Colors.deepOrange],
              ),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(28),
              ),
            ),
            child: Column(
              children: [
                const Icon(Icons.emoji_events, size: 60, color: Colors.white),
                const SizedBox(height: 12),
                Text(
                  '$unlockedCount/${achievements.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Badge Terbuka',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 16),
                LinearProgressIndicator(
                  value: unlockedCount / achievements.length,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 8),
                Text(
                  '${((unlockedCount / achievements.length) * 100).toStringAsFixed(0)}% Selesai',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// Achievement List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: achievements.length,
              itemBuilder: (context, index) {
                return AchievementCard(achievement: achievements[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Achievement {
  final IconData icon;
  final String title;
  final String description;
  final bool isUnlocked;
  final Color color;
  final int progress;
  final int target;

  Achievement({
    required this.icon,
    required this.title,
    required this.description,
    required this.isUnlocked,
    required this.color,
    required this.progress,
    required this.target,
  });
}

class AchievementCard extends StatelessWidget {
  final Achievement achievement;

  const AchievementCard({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          /// Badge Icon
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: achievement.isUnlocked
                  ? achievement.color.withValues(alpha: 0.2)
                  : Colors.grey.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              achievement.icon,
              size: 32,
              color: achievement.isUnlocked
                  ? achievement.color
                  : Colors.grey[400],
            ),
          ),

          const SizedBox(width: 16),

          /// Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        achievement.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: achievement.isUnlocked
                              ? Colors.black
                              : Colors.grey[600],
                        ),
                      ),
                    ),
                    if (achievement.isUnlocked)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Terbuka',
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  achievement.description,
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),

                /// Progress Bar
                if (!achievement.isUnlocked) ...[
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: achievement.progress / achievement.target,
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(
                            achievement.color,
                          ),
                          minHeight: 6,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${achievement.progress}/${achievement.target}',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
