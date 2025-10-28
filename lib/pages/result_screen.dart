import 'package:flutter/material.dart';
import 'quiz_level_screen.dart';

class ResultScreen extends StatelessWidget {
  final int correct;
  final int total;

  const ResultScreen({super.key, required this.correct, required this.total});

  @override
  Widget build(BuildContext context) {
    int wrong = total - correct;
    double score = (correct / total) * 100;

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text('Hasil Quiz'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Benar: $correct',
                style:
                const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Salah: $wrong',
                style:
                const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text('Nilai: ${score.toStringAsFixed(1)}',
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const QuizLevelScreen()),
                        (route) => false);
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 50, vertical: 15)),
              child: const Text('Kembali ke Level Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
