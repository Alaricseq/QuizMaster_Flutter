import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const QuizMasterApp());
}

class QuizMasterApp extends StatelessWidget {
  const QuizMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuizMaster',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const StartScreen(),
    );
  }
}

//
// 🏠 START SCREEN
//
class StartScreen extends StatefulWidget {
  const StartScreen({super.key});

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorTween;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 3))
          ..repeat(reverse: true);
    _colorTween = ColorTween(
      begin: Colors.orangeAccent,
      end: Colors.purpleAccent,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void startQuiz() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, __, ___) => const QuizScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorTween,
      builder: (context, _) => Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.yellow.shade200, _colorTween.value ?? Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "QuizMaster",
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [
                      Shadow(offset: Offset(2, 2), blurRadius: 6, color: Colors.black38),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: startQuiz,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    backgroundColor: Colors.deepOrangeAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    elevation: 6,
                  ),
                  child: const Text(
                    "Start Quiz",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//
// ❓ QUIZ SCREEN
//
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<Map<String, Object>> quizItems = [
    { 'q': 'What is Flutter?', 'choices': [ 'A backend framework', 'An open-source UI toolkit', 'A programming language', 'A database toolkit' ], 'answer': 'An open-source UI toolkit', },
    { 'q': 'Which language is used for Flutter?', 'choices': ['Kotlin', 'Dart', 'Java', 'Go'], 'answer': 'Dart', }, 
    { 'q': 'Who made Flutter?', 'choices': ['Apple', 'Google', 'Microsoft', 'Amazon'], 'answer': 'Google', }, 
    { 'q': 'What is the command to create a new Flutter project?', 'choices': [ 'flutter make project', 'flutter new app', 'flutter create project_name', 'flutter start' ], 'answer': 'flutter create project_name', },
    { 'q': 'What type of widget is immutable in Flutter?', 'choices': ['StatefulWidget', 'StatelessWidget', 'InheritedWidget', 'DynamicWidget'], 'answer': 'StatelessWidget', },
    { 'q': 'Which file is the entry point of a Flutter app?', 'choices': ['main.dart', 'index.dart', 'app.dart', 'start.dart'], 'answer': 'main.dart', },
    { 'q': 'What function is used to start a Flutter app?', 'choices': ['run()', 'runApp()', 'startApp()', 'initApp()'], 'answer': 'runApp()', },
    { 'q': 'Which widget is used to lay out other widgets vertically?', 'choices': ['Row', 'Column', 'Stack', 'Container'], 'answer': 'Column', },
    { 'q': 'What widget provides a basic visual layout structure (AppBar, Body, etc.)?', 'choices': ['Container', 'Scaffold', 'MaterialApp', 'SafeArea'], 'answer': 'Scaffold', },
    { 'q': 'Which widget is used to make a scrollable list of items?', 'choices': ['GridView', 'Column', 'ListView', 'Row'], 'answer': 'ListView', },
  ];

  int currentIndex = 0;
  int score = 0;
  bool isAnswered = false;
  String selectedAnswer = '';
  final List<Map<String, String>> answersGiven = [];

  void checkAnswer(String choice) {
    if (isAnswered) return; // avoid double tapping

    setState(() {
      selectedAnswer = choice;
      isAnswered = true;
    });

    final correct = quizItems[currentIndex]['answer'] as String;
    if (choice == correct) score++;

    answersGiven.add({
      'question': quizItems[currentIndex]['q'] as String,
      'selected': choice,
      'correct': correct,
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (currentIndex < quizItems.length - 1) {
        setState(() {
          currentIndex++;
          isAnswered = false;
          selectedAnswer = '';
        });
      } else {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (_, __, ___) => ResultScreen(
              total: quizItems.length,
              score: score,
              answers: answersGiven,
            ),
            transitionsBuilder: (_, animation, __, child) =>
                FadeTransition(opacity: animation, child: child),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = quizItems[currentIndex]['q'] as String;
    final choices = List<String>.from(quizItems[currentIndex]['choices'] as List)
      ..shuffle(Random());
    final correct = quizItems[currentIndex]['answer'] as String;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFE082), Color(0xFFFFAB91)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Progress bar
                TweenAnimationBuilder(
                  tween: Tween<double>(
                      begin: 0,
                      end: (currentIndex + 1) / quizItems.length.toDouble()),
                  duration: const Duration(milliseconds: 300),
                  builder: (context, value, _) => LinearProgressIndicator(
                    value: value,
                    backgroundColor: Colors.white24,
                    color: Colors.deepOrange,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 20),

                // Question text
                Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Choices
                ...choices.map((choice) {
                  Color? buttonColor;
                  if (isAnswered) {
                    if (choice == correct) buttonColor = Colors.green;
                    else if (choice == selectedAnswer) buttonColor = Colors.red;
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: buttonColor ?? Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                              color: Colors.black26,
                              offset: Offset(0, 2),
                              blurRadius: 4)
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () => checkAnswer(choice),
                        child: Text(
                          choice,
                          style: TextStyle(
                            color: buttonColor != null
                                ? Colors.white
                                : Colors.deepPurple,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//
// 🏁 RESULT SCREEN
//
class ResultScreen extends StatelessWidget {
  final int total;
  final int score;
  final List<Map<String, String>> answers;

  const ResultScreen({
    super.key,
    required this.total,
    required this.score,
    required this.answers,
  });

  String get message {
    final percent = (score / total) * 100;
    if (percent >= 80) return "🎉 Awesome Job!";
    if (percent >= 50) return "🙂 Good Try!";
    return "😅 Better Luck Next Time!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD180), Color(0xFFFF8A65)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Your Score: $score / $total",
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: ListView.builder(
                    itemCount: answers.length,
                    itemBuilder: (context, i) {
                      final a = answers[i];
                      final correct = a['correct']!;
                      final selected = a['selected']!;
                      final isRight = correct == selected;
                      return Card(
                        color: isRight ? Colors.green[100] : Colors.red[100],
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          title: Text(
                            a['question']!,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text("Your answer: $selected"),
                              Text("Correct answer: $correct"),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const StartScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text(
                    "Restart Quiz",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
