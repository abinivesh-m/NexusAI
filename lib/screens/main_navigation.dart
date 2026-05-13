import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'upload_screen.dart';
import 'quiz_screen.dart';
import 'viva_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),

    const UploadScreen(),

    QuizScreen(
      questions: [
        {
          "question": "What is Artificial Intelligence?",

          "options": ["AI", "Car", "Tree", "Phone"],

          "answer": "AI",
        },
      ],
    ),

    VivaScreen(
      vivaQuestions: [
        "Explain Artificial Intelligence",
        "Define Machine Learning",
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,

        backgroundColor: Colors.black,

        selectedItemColor: Colors.deepPurple,

        unselectedItemColor: Colors.white70,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.upload_file),
            label: "Upload",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: "Quiz"),

          BottomNavigationBarItem(
            icon: Icon(Icons.record_voice_over),
            label: "Viva",
          ),
        ],
      ),
    );
  }
}
