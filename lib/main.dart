import 'package:flutter/material.dart';
import 'screens/animated_splash_screen.dart';

void main() {
  runApp(const NexusAIApp());
}

class NexusAIApp extends StatelessWidget {
  const NexusAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NexusAI',
      theme: ThemeData.dark(),
      home: const AnimatedSplashScreen(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("NexusAI"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            const Text(
              "AI-Powered Study Assistant",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            buildButton("📄 Upload Notes"),
            buildButton("🎤 Viva Practice"),
            buildButton("🧠 Quiz Generator"),
            buildButton("🔊 Voice Reader"),
            buildButton("🤖 AI Chat Assistant"),
          ],
        ),
      ),
    );
  }

  Widget buildButton(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(
          onPressed: () {},
          child: Text(title, style: const TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
