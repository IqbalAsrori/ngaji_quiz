import 'package:flutter/material.dart';
import 'quiz_level_screen.dart';
import 'materi_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // 🔹 Posisi di tengah vertikal
            crossAxisAlignment: CrossAxisAlignment.center, // 🔹 Tengah horizontal
            children: [
              // 🔹 Gambar anak ngaji di tengah dengan ukuran proporsional
              SizedBox(
                height: 250, // atur tinggi (bisa 200–300 sesuai selera)
                child: Image.asset(
                  'assets/ngaji.png',
                  fit: BoxFit.contain, // menyesuaikan tanpa dipotong
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Ayo Belajar Ngaji',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
              const SizedBox(height: 50),

              // 🔹 Tombol ke menu Materi
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MateriScreen()),
                  );
                },
                child: const Text(
                  '📖 Materi',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),

              const SizedBox(height: 20),

              // 🔹 Tombol ke menu Quiz
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const QuizLevelScreen()),
                  );
                },
                child: const Text(
                  '🧠 Quiz',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
