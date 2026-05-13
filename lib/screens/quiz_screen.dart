import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  final List<dynamic> questions;

  const QuizScreen({super.key, required this.questions});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;

  int score = 0;

  bool answered = false;

  String selectedAnswer = "";

  void checkAnswer(String option) {
    setState(() {
      answered = true;

      selectedAnswer = option;

      if (option == widget.questions[currentQuestion]["answer"]) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < widget.questions.length - 1) {
      setState(() {
        currentQuestion++;

        answered = false;

        selectedAnswer = "";
      });
    } else {
      showDialog(
        context: context,

        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.black,

            title: const Text(
              "Quiz Completed",

              style: TextStyle(color: Colors.white),
            ),

            content: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                Text(
                  "Your Score: $score / ${widget.questions.length}",

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                LinearProgressIndicator(
                  value: score / widget.questions.length,

                  backgroundColor: Colors.grey,

                  color: Colors.green,
                ),

                const SizedBox(height: 20),

                Text(
                  score >= widget.questions.length * 0.7
                      ? "Excellent Performance!"
                      : score >= widget.questions.length * 0.4
                      ? "Good Attempt!"
                      : "Needs Improvement!",

                  style: TextStyle(
                    fontSize: 20,

                    fontWeight: FontWeight.bold,

                    color: score >= widget.questions.length * 0.7
                        ? Colors.green
                        : Colors.orange,
                  ),
                ),
              ],
            ),

            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);

                  Navigator.pop(context);
                },

                child: const Text("Close"),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var question = widget.questions[currentQuestion];

    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("AI Quiz"),

        centerTitle: true,

        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Question ${currentQuestion + 1}/${widget.questions.length}",

              style: const TextStyle(color: Colors.white70, fontSize: 18),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.grey.shade900,

                borderRadius: BorderRadius.circular(20),
              ),

              child: Text(
                question["question"],

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            ...question["options"].map<Widget>((option) {
              Color buttonColor = Colors.deepPurple;

              if (answered) {
                if (option == question["answer"]) {
                  buttonColor = Colors.green;
                } else if (option == selectedAnswer) {
                  buttonColor = Colors.red;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 20),

                child: SizedBox(
                  width: double.infinity,

                  child: ElevatedButton(
                    onPressed: answered ? null : () => checkAnswer(option),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,

                      padding: const EdgeInsets.symmetric(vertical: 20),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    child: Text(
                      option,

                      style: const TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
                ),
              );
            }).toList(),

            const Spacer(),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: answered ? nextQuestion : null,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,

                  padding: const EdgeInsets.symmetric(vertical: 20),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "Next Question",

                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
