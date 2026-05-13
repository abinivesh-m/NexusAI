// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

import 'quiz_screen.dart';
import 'viva_screen.dart';
import 'history_screen.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({
    super.key,
  });

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  String summary = "";

  bool isLoading = false;

  List<dynamic> quizQuestions = [];

  List<dynamic> vivaQuestions = [];

  List<String> historyList = [];

  final FlutterTts flutterTts = FlutterTts();

  Future<void> processPDF() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: true,
    );

    if (result != null) {
      setState(() {
        isLoading = true;
      });

      Uint8List pdfBytes = result.files.single.bytes!;

      PdfDocument document = PdfDocument(
        inputBytes: pdfBytes,
      );

      String text = PdfTextExtractor(
        document,
      ).extractText();

      document.dispose();

      text = text.replaceAll(
        '\n',
        ' ',
      );

      // ---------------- SUMMARY ----------------

      List<String> sentences = text.split('.');

      List<String> cleanSentences = [];

      for (var sentence in sentences) {
        if (sentence.trim().split(' ').length > 5) {
          cleanSentences.add(
            sentence.trim(),
          );
        }
      }

      String generatedSummary = "";

      for (int i = 0;
          i <
              min(
                5,
                cleanSentences.length,
              );
          i++) {
        generatedSummary += "• ${cleanSentences[i]}.\n\n";
      }

      // ---------------- QUIZ ----------------

      List<dynamic> generatedQuiz = [];

      List<String> distractors = [
        "Data Structure",
        "Operating System",
        "Artificial Intelligence",
        "Machine Learning",
        "Database Management",
        "Cloud Computing",
        "Cyber Security",
        "Computer Networks",
      ];

      for (int i = 0;
          i <
              min(
                5,
                cleanSentences.length,
              );
          i++) {
        String sentence = cleanSentences[i];

        List<String> words = sentence.split(' ');

        String keyword = "";

        for (var word in words) {
          String clean = word.replaceAll(
            RegExp(
              r'[^a-zA-Z]',
            ),
            '',
          );

          if (clean.length > 6 &&
              clean.toLowerCase() != "system" &&
              clean.toLowerCase() != "method" &&
              clean.toLowerCase() != "introduction" &&
              clean.toLowerCase() != "technology" &&
              clean.toLowerCase() != "computer") {
            keyword = clean;

            break;
          }
        }

        if (keyword.isNotEmpty) {
          String questionSentence = sentence.replaceFirst(
            keyword,
            '_____',
          );

          List<String> options = [];

          options.add(keyword);

          distractors.shuffle();

          options.addAll(
            distractors.take(3),
          );

          options = options.toSet().toList();

          options.shuffle();

          generatedQuiz.add({
            "question": "Fill in the blank:\n\n$questionSentence",
            "options": options,
            "answer": keyword,
          });
        }
      }

      // ---------------- VIVA ----------------

      List<dynamic> generatedViva = [];

      List<String> vivaTemplates = [
        "Explain {}.",
        "Define {}.",
        "Describe the importance of {}.",
        "How does {} work?",
        "What do you understand by {}?"
      ];

      Set<String> keywords = {};

      for (var sentence in cleanSentences) {
        List<String> words = sentence.split(' ');

        for (var word in words) {
          String clean = word.replaceAll(
            RegExp(
              r'[^a-zA-Z]',
            ),
            '',
          );

          if (clean.length > 6 &&
              clean.toLowerCase() != "system" &&
              clean.toLowerCase() != "method" &&
              clean.toLowerCase() != "introduction") {
            keywords.add(clean);

            break;
          }
        }
      }

      List<String> keywordList = keywords.toList();

      for (int i = 0;
          i <
              min(
                5,
                keywordList.length,
              );
          i++) {
        vivaTemplates.shuffle();

        generatedViva.add(
          vivaTemplates.first.replaceAll(
            '{}',
            keywordList[i],
          ),
        );
      }

      setState(() {
        summary = generatedSummary;

        quizQuestions = generatedQuiz;

        vivaQuestions = generatedViva;

        historyList.insert(
          0,
          generatedSummary,
        );

        isLoading = false;
      });
    }
  }

  Future<void> speakSummary() async {
    await flutterTts.setLanguage(
      'en-US',
    );

    await flutterTts.setSpeechRate(
      0.4,
    );

    await flutterTts.speak(
      summary,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "Upload Notes",
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: processPDF,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                  ),
                  child: const Text(
                    "Upload PDF",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: speakSummary,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                  ),
                  child: const Text(
                    "Read Summary",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              if (isLoading)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(
                      25,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(
                          0.4,
                        ),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      const CircularProgressIndicator(
                        color: Colors.deepPurple,
                        strokeWidth: 5,
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      const Text(
                        "NexusAI is Thinking...",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      const Text(
                        "Analyzing uploaded PDF\nGenerating smart summary\nPreparing quiz & viva questions",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 17,
                          height: 1.7,
                        ),
                      ),
                      const SizedBox(
                        height: 25,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Colors.deepPurple,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Colors.purpleAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              const SizedBox(
                height: 30,
              ),
              if (!isLoading && summary.isNotEmpty)
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => QuizScreen(
                                questions: quizQuestions,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                          ),
                        ),
                        child: const Text(
                          "Generate Quiz",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => VivaScreen(
                                vivaQuestions: vivaQuestions,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                          ),
                        ),
                        child: const Text(
                          "Generate Viva",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HistoryScreen(
                                history: historyList,
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueGrey,
                          padding: const EdgeInsets.symmetric(
                            vertical: 20,
                          ),
                        ),
                        child: const Text(
                          "View History",
                          style: TextStyle(
                            fontSize: 22,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(
                        20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade900,
                        borderRadius: BorderRadius.circular(
                          20,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "AI Summary",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            summary,
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.white70,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
