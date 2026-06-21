import 'package:flutter/material.dart';
import 'package:quiz_app/constants/gradient.dart';
import 'package:quiz_app/constants/styled_text.dart';
import 'package:quiz_app/data/questions_answer.dart';
import 'package:quiz_app/questions_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return GradientContainer(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/quiz-logo.png',
              width: 300,
              color: const Color.fromARGB(123, 242, 239, 239),
            ),
            const SizedBox(
              height: 80,
            ),
            const StyledText(
              text: 'Learn Flutter the fun way !',
              fs: 24,
              color: Color.fromARGB(255, 237, 223, 252),
            ),
            const SizedBox(
              height: 30,
            ),
            OutlinedButton.icon(
              onPressed: () {
                selectedAnswers.clear();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const QuestionsScreen(),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                elevation: 5,
                foregroundColor: Colors.white,
                padding: EdgeInsets.only(
                  top: 8,
                  bottom: 8,
                  right: 15,
                  left: 15,
                ),
              ),
              icon: const Icon(
                Icons.arrow_right_alt,
                color: Colors.white,
              ),
              label: const StyledText(
                text: 'Start Quiz',
                fs: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
