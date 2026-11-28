import 'dart:math';
import 'package:flutter/material.dart';
import 'gradient_background.dart';
import 'mood_card.dart';

class MoodPage extends StatefulWidget {
  const MoodPage({super.key});

  @override
  State<MoodPage> createState() => _MoodPageState();
}

class _MoodPageState extends State<MoodPage> {
  final List<Map<String, String>> moods = [
    {
      'image': 'assets/images/happy.png',
      'title': 'Радость',
      'subtitle': 'Всё просто отлично!',
    },
    {
      'image': 'assets/images/sad.png',
      'title': 'Грусть',
      'subtitle': 'Сегодня немного грустно',
    },
    {
      'image': 'assets/images/surprised.png',
      'title': 'Удивление',
      'subtitle': 'Вот это поворот!',
    },
    {
      'image': 'assets/images/calm.png',
      'title': 'Спокойствие',
      'subtitle': 'Полный дзен',
    },
  ];

  int index = 0;

  void changeMood() {
    final random = Random();
    setState(() {
      index = random.nextInt(moods.length);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mood = moods[index];
    return Scaffold(
      body: GradientBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MoodCard(
                imagePath: mood['image']!,
                title: mood['title']!,
                subtitle: mood['subtitle']!,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: changeMood,
                child: const Text('Сменить настроение'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
