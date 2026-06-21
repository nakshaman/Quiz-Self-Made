import 'package:flutter/material.dart';
import 'package:quiz_app/constants/styled_text.dart';

class ResultItem extends StatelessWidget {
  const ResultItem({
    super.key,
    required this.color,
    required this.questionNumber,
    required this.questionNumberColor,
    required this.questionString,
    required this.questionFontSize,
    required this.answer,
    required this.selectedAnswer,
    required this.answerFontSize,
    required this.selectedAnswerColor,
  });
  final Color color;
  final int questionNumber;
  final Color questionNumberColor;
  final String questionString;
  final double questionFontSize;
  final String answer;
  final String selectedAnswer;
  final double answerFontSize;
  final Color selectedAnswerColor;
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(15),
      elevation: 5,
      child: ListTile(
        contentPadding: EdgeInsets.all(10),
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: questionNumberColor,
          child: StyledText(
            text: questionNumber.toString(),
            fs: 20,
            color: Colors.white,
          ),
        ),
        title: StyledText(
          text: questionString,
          fs: questionFontSize,
          textAlign: TextAlign.start,
        ),
        subtitle: Column(
          spacing: 2,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 16,
            ),
            StyledText(
              text: 'Your answer : $selectedAnswer',
              fs: answerFontSize,
              color: selectedAnswerColor,
              textAlign: TextAlign.start,
            ),
            StyledText(
              text: 'Correct Answer : $answer',
              fs: answerFontSize,
              textAlign: TextAlign.start,
            ),
          ],
        ),
      ),
    );
  }
}
