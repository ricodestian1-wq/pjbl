import 'package:flutter/material.dart';
import 'quis_result.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;
  String? selectedAnswer;
  bool showFeedback = false;
  bool isCorrect = false;

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'Makanan khas Malang yang banyak diburu wisatawan adalah?',
      'image': 'assets/images/1.jpg',
      'options': ['A', 'B', 'C'],
      'answers': ['Bakso', 'Rendang', 'Gado-gado'],
      'correct': 'A',
    },
    {
      'question': 'Berapa ketinggian Gunung Bromo dari permukaan laut?',
      'image': 'assets/images/2.jpg',
      'options': ['A', 'B', 'C'],
      'answers': ['2.100 mdpl', '2.329 mdpl', '2.500 mdpl'],
      'correct': 'B',
    },
    {
      'question':
          'Tempat wisata di Malang yang terkenal dengan rumah warna-warni adalah?',
      'image': 'assets/images/kampungwarnawarni.jpg',
      'options': ['A', 'B', 'C'],
      'answers': ['Kampung Warna-Warni', 'Jatim Park', 'Batu Secret Zoo'],
      'correct': 'A',
    },
    {
      'question': 'Air terjun yang terkenal di kawasan Batu, Malang adalah?',
      'image': 'assets/images/4.jpg',
      'options': ['A', 'B', 'C'],
      'answers': ['Coban Rondo', 'Coban Pelangi', 'Tumpak Sewu'],
      'correct': 'A',
    },
    {
      'question':
          'Tempat wisata buatan yang cocok untuk liburan keluarga di Malang adalah',
      'image': 'assets/images/5.jpg',
      'options': ['A', 'B', 'C'],
      'answers': ['Selecta', 'Jatim Park 2', 'Batu Night Spectacular'],
      'correct': 'B',
    },
  ];

  void checkAnswer(String answer) {
    setState(() {
      selectedAnswer = answer;
      isCorrect = answer == questions[currentQuestion]['correct'];
      showFeedback = true;
      if (isCorrect) score++;
    });
  }

  void nextQuestion() {
    if (!isCorrect) {
      setState(() {
        selectedAnswer = null;
        showFeedback = false;
      });
    } else {
      if (currentQuestion < questions.length - 1) {
        setState(() {
          currentQuestion++;
          selectedAnswer = null;
          showFeedback = false;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                QuizResultPage(score: score, totalQuestions: questions.length),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    final progress = (currentQuestion + 1) / questions.length;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue,
        title: const Text('Wisata Kuliner & Budaya Malang'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          /// PROGRESS BAR
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pertanyaan ${currentQuestion + 1} of ${questions.length}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: Colors.grey[300],
                    valueColor: const AlwaysStoppedAnimation(Color(0xFF00BCD4)),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// IMAGE
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      question['image'],
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// QUESTION
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      question['question'],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// OPTIONS
                  ...List.generate(question['options'].length, (index) {
                    final option = question['options'][index];
                    final answer = question['answers'][index];
                    final isSelected = selectedAnswer == option;

                    return GestureDetector(
                      onTap: showFeedback ? null : () => checkAnswer(option),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? (isCorrect ? Colors.green : Colors.red)
                                : Colors.grey,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.blue,
                              child: Text(
                                option,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Text(
                                answer,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 16),

                  /// FEEDBACK
                  if (showFeedback)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isCorrect ? Colors.green[50] : Colors.red[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isCorrect
                            ? '🎉 Jawaban benar!'
                            : '❌ Jawaban salah, coba lagi!',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),

                  const SizedBox(height: 24),

                  /// BUTTON
                  if (showFeedback)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: nextQuestion,
                        child: Text(isCorrect ? 'Lanjut' : 'Ulangi'),
                      ),
                    ),

                  const SizedBox(height: 40),

                  /// 🔥 TAMBAHAN BIAR TIDAK SEPI
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.lightbulb, color: Colors.orange),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Tahukah kamu? Gunung Bromo berada di kawasan Taman Nasional Bromo Tengger Semeru.',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),
                        const SizedBox(width: 12),
                        Text(
                          'Skor sementara: $score',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    '© 2026 WisataKu • Quiz Edukatif',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
