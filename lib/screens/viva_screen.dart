import 'package:flutter/material.dart';

class VivaScreen extends StatelessWidget {
  final List<dynamic> vivaQuestions;

  const VivaScreen({super.key, required this.vivaQuestions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("AI Viva Questions"),

        centerTitle: true,

        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView.builder(
          itemCount: vivaQuestions.length,

          itemBuilder: (context, index) {
            return Container(
              margin: const EdgeInsets.only(bottom: 20),

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.grey.shade900,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  CircleAvatar(
                    backgroundColor: Colors.deepPurple,

                    child: Text(
                      "${index + 1}",

                      style: const TextStyle(color: Colors.white),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: Text(
                      vivaQuestions[index],

                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
