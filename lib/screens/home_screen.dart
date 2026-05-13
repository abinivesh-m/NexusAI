import 'package:flutter/material.dart';

import 'upload_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("NexusAI"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 40),

              Image.asset("assets/images/logo.png", height: 260),

              const SizedBox(height: 30),

              const Text(
                "NexusAI",

                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                "AI-Powered Study, Quiz & Viva Assistant",

                textAlign: TextAlign.center,

                style: TextStyle(fontSize: 18, color: Colors.white70),
              ),

              const SizedBox(height: 60),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) => const UploadScreen(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,

                    padding: const EdgeInsets.symmetric(vertical: 20),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  child: const Text(
                    "Upload Notes",

                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) => QuizScreen(
                          questions: [
                            {
                              "question": "What is Artificial Intelligence?",

                              "options": ["AI", "Car", "Tree", "Phone"],

                              "answer": "AI",
                            },

                            {
                              "question": "Which language is used in Flutter?",

                              "options": ["Python", "Java", "Dart", "C++"],

                              "answer": "Dart",
                            },
                          ],
                        ),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,

                    padding: const EdgeInsets.symmetric(vertical: 20),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  child: const Text(
                    "Open Quiz",

                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.grey.shade900,

                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      "Features",

                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(
                      children: [
                        Icon(Icons.picture_as_pdf, color: Colors.deepPurple),

                        SizedBox(width: 10),

                        Text(
                          "PDF Upload",

                          style: TextStyle(fontSize: 18, color: Colors.white70),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Row(
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.deepPurple),

                        SizedBox(width: 10),

                        Text(
                          "AI Summary",

                          style: TextStyle(fontSize: 18, color: Colors.white70),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Row(
                      children: [
                        Icon(Icons.quiz, color: Colors.deepPurple),

                        SizedBox(width: 10),

                        Text(
                          "Dynamic Quiz",

                          style: TextStyle(fontSize: 18, color: Colors.white70),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Row(
                      children: [
                        Icon(Icons.record_voice_over, color: Colors.deepPurple),

                        SizedBox(width: 10),

                        Text(
                          "Voice Assistant",

                          style: TextStyle(fontSize: 18, color: Colors.white70),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Row(
                      children: [
                        Icon(Icons.school, color: Colors.deepPurple),

                        SizedBox(width: 10),

                        Text(
                          "Viva Questions",

                          style: TextStyle(fontSize: 18, color: Colors.white70),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
