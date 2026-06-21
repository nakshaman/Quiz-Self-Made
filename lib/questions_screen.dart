import 'package:flutter/material.dart';
import 'package:quiz_app/constants/gradient.dart';
import 'package:quiz_app/constants/styled_text.dart';
import 'package:quiz_app/data/questions_answer.dart';
import 'package:quiz_app/result_page.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  int currentQuestionIndex = 0;
  void answerQuestion(String selecteAnswer) {
    selectedAnswers.add(selecteAnswer);
    setState(() {
      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
        currentAnswers = questions[currentQuestionIndex].getShuffledAnswer();
      } else {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ResultPage()),
        );
      }
    });
  }

  late List<String> currentAnswers;
  @override
  void initState() {
    super.initState();
    currentAnswers = questions[currentQuestionIndex].getShuffledAnswer();
  }

  @override
  Widget build(BuildContext context) {
    return GradientContainer(
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12),
              margin: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 191, 133, 229),
                borderRadius: BorderRadius.circular(12),
              ),
              child: StyledText(
                text: questions[currentQuestionIndex].question,
                fs: 20,
                color: Colors.black,
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: questions[currentQuestionIndex].answers.length,
              itemBuilder: (context, index) {
                final currentAnswer = currentAnswers[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(116, 187, 86, 205),
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 12,
                      ),
                      side: const BorderSide(color: Colors.white, width: 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      answerQuestion(currentAnswer);
                    },
                    child: StyledText(
                      text: currentAnswer,
                      fs: 18,
                      color: Colors.white,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
