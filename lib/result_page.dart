import 'package:flutter/material.dart';
import 'package:quiz_app/constants/gradient.dart';
import 'package:quiz_app/constants/result_item.dart';
import 'package:quiz_app/constants/styled_text.dart';
import 'package:quiz_app/data/questions_answer.dart';
import 'package:quiz_app/home_page.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});
  int checkScore() {
    int score = 0;
    for (int i = 0; i < questions.length && i < selectedAnswers.length; i++) {
      if (selectedAnswers[i] == questions[i].answers[0]) score++;
    }
    return score;
  }

  @override
  Widget build(BuildContext context) {
    int score = checkScore();
    return GradientContainer(
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            StyledText(
              text: 'Your answered $score / ${questions.length} correctly.',
              fs: 18,
              color: Colors.white,
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final question = questions[index].question;
                  final answer = questions[index].answers[0];
                  final selectedAnswer = selectedAnswers[index];
                  return ResultItem(
                    color: Colors.white,
                    questionNumber: index + 1,
                    questionNumberColor: selectedAnswer == answer
                        ? Colors.blue
                        : Colors.red,
                    questionString: question,
                    questionFontSize: 18,
                    answer: answer,
                    selectedAnswer: selectedAnswer,
                    answerFontSize: 13,
                    selectedAnswerColor: answer == selectedAnswer
                        ? Colors.blue
                        : Colors.red,
                  );
                },
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.white),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 20,
                ),
              ),
              onPressed: () {
                selectedAnswers.clear();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomePage(),
                  ),
                );
              },
              icon: const Icon(
                Icons.restart_alt,
                color: Colors.white,
              ),
              label: const StyledText(
                text: 'Restart Quiz',
                fs: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
